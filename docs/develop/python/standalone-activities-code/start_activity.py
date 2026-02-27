import asyncio
from datetime import timedelta

from my_activity import ComposeGreetingInput, compose_greeting
from temporalio.client import Client


async def my_application():
    client = await Client.connect("localhost:7233")

    activity_handle = await client.start_activity(
        compose_greeting,
        args=[ComposeGreetingInput("Hello", "World")],
        id="my-standalone-activity-id",
        task_queue="hello-standalone-activity-task-queue",
        start_to_close_timeout=timedelta(seconds=10),
    )

    activity_result = await activity_handle.result()
    print(f"Activity result: {activity_result}")

    activity_handle = client.get_activity_handle(
        activity_id="my-standalone-activity-id",
        activity_run_id="the-run-id",
    )


if __name__ == "__main__":
    asyncio.run(my_application())
