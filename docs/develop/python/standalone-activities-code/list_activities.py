import asyncio

from temporalio.client import Client


async def my_application():
    client = await Client.connect("localhost:7233")

    activities = await client.list_activities(
        query="TaskQueue = 'my-task-queue'",
    )

    async for info in activities:
        print(
            f"ActivityID: {info.activity_id}, Type: {info.activity_type}, Status: {info.status}"
        )


if __name__ == "__main__":
    asyncio.run(my_application())
