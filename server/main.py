import asyncio

from fastapi import FastAPI, WebSocket

from server.services.llm_service import LLMService
from server.services.sort_source_service import SortSourceService
from services.search_service import SearchService
from pydantic_models.chat_body import ChatBody

app = FastAPI()

search_service = SearchService()
sort_source_service = SortSourceService()
llm_service = LLMService()


# chat websocket
@app.websocket("/ws/chat")
async def websocket_chat_endpoint(websocket: WebSocket):
    await websocket.accept()

    try:
        await asyncio.sleep(0.1)
        data = await websocket.receive_json()
        query = data.get("query")
        search_results = search_service.web_search(query)
        sorted_results = sort_source_service.sort_sources(query, search_results)
        await asyncio.sleep(0.1)
        await websocket.send_json({"type": "search_result", "data": sorted_results})
        for chunk in llm_service.generate_response(query, sorted_results):
            await asyncio.sleep(0.1)
            await websocket.send_json({"type": "content", "data": chunk})

    except:
        print("Unexpected error occurred")
    finally:
        await websocket.close()
        
#chat
@app.post("/chat")
def chat_endpoint(body : ChatBody):
    # these all taks that we have to do. now 
    #search the web and find the appropriate sources 
    search_results = search_service.web_search()
    #sort the sources 
    sorted_results  = sort_source_service.sort_sources(body.query , search_results)
    response = llm_service.generate_response(body.query, sorted_results)
    #generate the responses using LLMs 
    return response
