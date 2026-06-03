## ===============================================
# Chapter 2 Exercises

# Some questions do not require you to write code.
# These will have a specific place for you to
# write your answer.

# If you need help:
#    - Look in chapter2/2-demo.R to help you.
#    - Ask for help.

## ===============================================
## Exercises for sections 2.1 - 2.3

# 1. Set up a chat interface with the LLM by running
#    the code provided below.

library(ellmer)

system_prompt = "You answer in approximately 20 words or less."

chat = chat(
  name = "google_gemini/gemini-2.5-flash-lite",
  system_prompt = system_prompt
)

# 2. Ask the LLM what the Python Pandas package is

# Your Q2 code here
chat$chat("What is the Python Pandas package?")

# 3. Ask the LLM how to create a Pandas DataFrame

# Your Q3 code here
chat$chat("Provide the Python code for creating a Pandas DataFrame")

# 4. Does the answer look plausible?

# Pandas is a very well known Python package, so the LLM would
# be expected to understand it

# 5. Now ask the LLM what the ellmer package is (don't specify the language)

# Your Q5 code here
chat$chat("What is the ellmer package?")

# 6. Now ask again, this time specifying that it is an R package

# Your Q6 code here
chat$chat("What is the ellmer R package?")

# 7. Do any of the answers look plausible?

# LLMs might not handle lesser-known packages very well.
# It may have initially thought you were still talking
# about a Python package, based on the conversation history.

# 8. Run the code below to read the contents of the {ellmer}
#    package README.md file into a string.

ellmer_readme = readLines(
  "https://raw.githubusercontent.com/tidyverse/ellmer/refs/heads/main/README.md"
)
ellmer_readme

# 9. Re-initialise the chat interface, this time using the
#    updated system prompt provided below. Then resubmit your
#    user prompt from Q5

system_prompt = paste(
  "You answer in approximately 20 words or less.",
  ellmer_readme
)

chat = chat(
  name = "google_gemini/gemini-2.5-flash-lite",
  system_prompt = system_prompt
)

# Your Q9 code here
chat$chat("What is the ellmer package?")

# 10. Repeat Q9, but this time see if you can get the LLM
#     to throw in some basketball metaphors

chat = chat(
  name = "google_gemini/gemini-2.5-flash-lite",
  system_prompt = paste(
    "You're a sports enthusiast who particularly enjoys a good basketball metaphor.",
    system_prompt
  ),
)

# Your Q10 code here
chat$chat("What is the ellmer package?")

## ===============================================
## Exercises for sections 2.4 - 2.5

# 1. Initialise a new chat interface by running the code below

chat = chat(
  name = "google_gemini/gemini-2.5-flash-lite",
  system_prompt = "You answer in approximately 100 words or less."
)

# 2. Use a structured query to find out the name of the winner in 1066

# Your Q2 code here
type_name = type_string("The person's name")

chat$chat_structured(
  "Who was the winner in 1066?",
  type = type_name
)

# 3. Now find out the name, age and nationality of the winner in 1066

# Your Q3 code here
type_person = type_object(
  name = type_string("The person's name"),
  age = type_integer("The person's age in years"),
  nationality = type_string("The person's nationality")
)

chat$chat_structured(
  "Who was the winner in 1066?",
  type = type_person
)

# 4. Who were the key contenders for the English throne in 1066?
#    Find out the name, age (in years) and nationality of each of them.
#    Additionally find out the "fate of the person after the event"
#    as an additional column of information.
#    Hint: try using `type_array()`

# Your Q4 code here
type_people = type_array(
  type_object(
    name = type_string("The person's name"),
    age = type_integer("The person's age in years"),
    nationality = type_string("The person's nationality"),
    fate = type_string("Fate of the person after the event")
  )
)

people = chat$chat_structured(
  "Who were the key players in 1066?",
  type = type_people
)

# 5. In the current folder you will find a plot.png image with an example
#    graph. Use image encoding to learn about what trends the plot shows.

# Your Q5 code here
chat$chat(
  "What are the key trends that can be taken from the plot?",
  content_image_file("chapter2/plot.png")
)

# 6. Let's go a step further. See if you can get the LLM API to generate
#    plotting code to reproduce the plot using ggplot2. The example code
#    should be fully self-contained (i.e., it should include data variables
#    for plotting).

# Your Q6 code here
chat$chat(
  "Provide the ggplot2 code to reproduce this graph. The code should include
  the data variables for plotting.",
  content_image_file("chapter2/plot.png")
)

# 7. Copy the code produced in Question 6 into the space below and try running
#    it. Does it work?

# Your Q7 code here

