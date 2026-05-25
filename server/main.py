from fastapi import FastAPI

from server.services.sort_source_service import SortSourceService
from services.search_service import SearchService
from pydantic_models.chat_body import ChatBody

app = FastAPI()

search_service = SearchService()
sort_source_service = SortSourceService()

@app.get("/")
def home():
    return {"message": "Perplexity Clone Backend Running"}

@app.post("/chat")
def chat_endpoint(body : ChatBody):
    # these all taks that we have to do. now 
    #search the web and find the appropriate sources 
    search_results = search_service.web_search()
    print(search_results)
    #sort the sources 
    sorted_results  = sort_source_service.sort_sources(body.query , search_results)
    #generate the responses using LLMs 
    print(body.query)
    return body.query
