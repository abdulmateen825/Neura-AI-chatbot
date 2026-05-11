import asyncio
from fastapi import FastAPI, WebSocket
from pydantic_models.chat_body import ChatBody
from services.llm import LLMService
from services.sortsearch import SortSourceService
from services.search import SeacrhSErvice

# 👇 DALL·E support
from pydantic import BaseModel
import openai
from fastapi.middleware.cors import CORSMiddleware

# Replace this with your actual OpenAI API key


app = FastAPI()

# Allow cross-origin requests (for your Flutter app)
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],  
    allow_methods=["*"],
    allow_headers=["*"],
)


search_service = SeacrhSErvice()
sort_source_service = SortSourceService()
llm_service = LLMService()


@app.websocket("/ws/chat")
async def websocket_chat_endpoint(websocket: WebSocket):
    await websocket.accept()

    try:
        while True:
            try:
                # Wait for next message
                data = await websocket.receive_json()
                query = data.get("query")
                
                # Search & sort
                search_results = search_service.web_search(query)
                sorted_results = sort_source_service.sort_sources(query, search_results)

                await websocket.send_json({
                    "type": "search_results",
                    "data": sorted_results
                })

                # Stream LLM response chunks
                for chunk in llm_service.generate_response(query, sorted_results):
                    await asyncio.sleep(0.1)
                    await websocket.send_json({
                        "type": "content",
                        "data": chunk
                    })

            except Exception as inner_error:
                print(f"Inner loop error: {inner_error}")
                break  # Stop the loop if client disconnects or error occurs

    except Exception as outer_error:
        print(f"WebSocket outer error: {outer_error}")

    finally:
        await websocket.close()
        print("WebSocket closed")


# @app.websocket("/ws/chat")
# async def websocket_chat_endpoint(websocket: WebSocket):
#     await websocket.accept()

#     try:
#         await asyncio.sleep(0.1)
#         data = await websocket.receive_json()
#         query = data.get("query")
#         search_results = search_service.web_search(query)
#         sorted_results = sort_source_service.sort_sources(query, search_results)

#         await asyncio.sleep(0.1)
#         await websocket.send_json({"type": "searc_results", "data": sorted_results})

#         for chunk in llm_service.generate_response(query, sorted_results):
#             await asyncio.sleep(0.1)
#             await websocket.send_json({"type": "content", "data": chunk})

#     except Exception as e:
#         print(f"Unexpected error: {e}")

#     finally:
#         await websocket.close()

# -------------------------------
# 🔁 HTTP POST Chatbot Endpoint
# -------------------------------
@app.post("/chat")
def chat_endpoint(body: ChatBody):
    search_results = search_service.web_search(body.query)
    sorted_results = sort_source_service.sort_sources(body.query, search_results)
    response = llm_service.generate_response(body.query, sorted_results)
    return response

# -------------------------------
# 🎨 DALL·E Image Generator
# -------------------------------
# class Prompt(BaseModel):
#     prompt: str

# @app.post("/generate-image")
# async def generate_image(prompt: Prompt):
#     try:
#         response = openai.Image.create(
#             prompt=prompt.prompt,
#             n=1,
#             size="512x512"
#         )
#         image_url = response["data"][0]["url"]
#         return {"image_url": image_url}
#     except Exception as e:
#         return {"error": str(e)}





# import asyncio
# from fastapi import FastAPI,WebSocket
# from pydantic_models.chat_body import ChatBody
# from services.llm import LLMService
# from services.sortsearch import SortSourceService
# from services.search import SeacrhSErvice


# app = FastAPI()

# search_service = SeacrhSErvice()
# sort_source_service = SortSourceService()
# llm_service=LLMService()

# @app.websocket("/ws/chat")
# async def websocket_chat_endpoint(websocket: WebSocket):
#     await websocket.accept()

#     try:
#         await asyncio.sleep(0.1)
#         data = await websocket.receive_json()
#         query = data.get("query")
#         search_results=search_service.web_search(query)
    
#         sorted_results=sort_source_service.sort_sources(query,search_results)
#         await asyncio.sleep(0.1)
#         await websocket.send_json({"type":"searc_results","data":sorted_results})

#         for chunk in llm_service.generate_response(query,sorted_results):
#             await asyncio.sleep(0.1)
#             await websocket.send_json({"type":"content","data":chunk})
    
        


#     except:
#         print("unexpected error")

#     finally:
#         await websocket.close()



# @app.post("/chat")
# def chat_endpoint(body: ChatBody):
#     search_results=search_service.web_search(body.query)
    
#     sorted_results=sort_source_service.sort_sources(body.query,search_results)
#     response = llm_service.generate_response(body.query,sorted_results)
    
#     return response

