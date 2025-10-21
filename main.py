from mcp2py import load
import dspy
from dotenv import load_dotenv

load_dotenv()  # Load environment variables from .env file

dspy.configure(lm=dspy.LM("openai/gpt-5-mini", temperature=1, max_tokens=20000))

# Load MCP server
browser = load("npx chrome-devtools-mcp@latest --headless --isolated")

# Pass tools directly to DSPy
browser_agent = dspy.ReAct("command -> results", tools=browser.tools)

res = browser_agent(
    command="Visit https://en.wikipedia.org/wiki/Special:Random and summarize the content in a few sentences. Include the URL of the page.",
)

# print(res)
print(res.results)
