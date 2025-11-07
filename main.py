# main.py
from fastapi import FastAPI
from pydantic import BaseModel

# 这是你在写的东西：定义数据结构
class Item(BaseModel):
    name: str
    price: float

# 这是你在写的东西：创建 FastAPI 应用实例
app = FastAPI()

# 这是你在写的东西：定义 API 端点和它的逻辑
@app.post("/items/")
async def create_item(item: Item):
    # 你的业务逻辑，比如存入数据库
    print(f"收到新物品: {item.name}")
    return {"item_name": item.name, "item_price": item.price}

@app.get("/")
async def read_root():
    return {"message": "欢迎使用我的API"}