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

# 3. Ask the LLM how to create a Pandas DataFrame

# Your Q3 code here

# 4. Does the answer look plausible?


# 5. Now ask the LLM what the ellmer package is (don't specify the language)

# Your Q5 code here

# 6. Now ask again, this time specifying that it is an R package

# Your Q6 code here

# 7. Do any of the answers look plausible?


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

# 10. Repeat Q9, but this time see if you can get the LLM
#     to throw in some basketball metaphors

chat = chat(
  name = "google_gemini/gemini-2.5-flash-lite",
  system_prompt = # add a system prompt here
)

# Your Q10 code here

## ===============================================
## Exercises for sections 2.4 - 2.5

# 1. Initialise a new chat interface by running the code below

chat = chat(
  name = "google_gemini/gemini-2.5-flash-lite",
  system_prompt = "You answer in approximately 100 words or less."
)

# 2. Use a structured query to find out the name of the winner in 1066

# Your Q2 code here


# 3. Now find out the name, age and nationality of the winner in 1066

# Your Q3 code here


# 4. Who were the key contenders for the English throne in 1066?
#    Find out the name, age (in years) and nationality of each of them.
#    Additionally find out the "fate of the person after the event"
#    as an additional column of information.
#    Hint: try using `type_array()`

# Your Q4 code here


# 5. In the current folder you will find a plot.png image with an example
#    graph. Use image encoding to learn about what trends the plot shows.

# Your Q5 code here

# 6. Let's go a step further. See if you can get the LLM API to generate
#    plotting code to reproduce the plot using ggplot2. The example code
#    should be fully self-contained (i.e., it should include data variables
#    for plotting).

# Your Q6 code here

# 7. Copy the code produced in Question 6 into the space below and try running
#    it. Does it work?

# Your Q7 code here

