## ===============================================
## Section 2.1: Connecting to the LLM

library(ellmer)

# Set up the chat interface

chat = chat(
  name = "google_gemini/gemini-2.5-flash-lite",
  # More on the system prompt later!
  system_prompt = "You answer in approximately 50 words or less."
)

# See https://ellmer.tidyverse.org/#providers for a list of all providers

## ===============================================
## Section 2.2: User prompts

# Let's test some general knowledge...

chat$chat("What happened in 1066?")
chat$chat("Who was the first person to set foot on the moon?")

# How about something more obscure?

chat$chat("What is the North East Data Science meetup?")

# Be careful: it's stating information as fact but it
# might just be an educated guess based on the name
# "North East Data Science meetup"

# Let's try to get an honest answer

chat$chat(
  paste(
    "What is the North East Data Science meetup?",
    "Please be honest if you don't know the answer."
  )
)

# What about a made-up meetup?

chat$chat("What is the North East Teletubbies meetup?")

# Requesting shorter answers

chat$chat("Summarise what happened in 1066 in no more than 5 words")

# Testing real-time knowledge

chat$chat("What is today's date?")

## ===============================================
## Switch to slides

## ===============================================
## Section 2.3: System prompts

# Controlling style of outputs

system_prompt = paste(
  "You are a university professor who understands",
  "how to make history fun and exciting. You also love",
  "bird watching and enjoy bird-related metaphors.",
  "You provide concise answers that are 50 words or less."
)

chat = chat(
  name = "google_gemini/gemini-2.5-flash-lite",
  system_prompt = system_prompt
)

chat$chat("What happened in 1066?")

## ===============================================
## Your go!
# File: chapter2/2-exercises.R
# Sections: 2.1 - 2.3
# Time: 10 minutes
countdown::countdown(minutes = 10)

## ===============================================
## Switch to slides

## ===============================================
## Section 2.4: Structured output

# Initialise the chat interface

chat = chat(
  name = "google_gemini/gemini-2.5-flash-lite",
  system_prompt = "You answer in approximately 50 words or less."
)

# LLM API provides an "unstructured" output string by default

chat$chat("Who was the first person to set foot on the moon?")

# Let's provide a schema for the return data

type_person = type_object(
  name = type_string(),
  age = type_integer(),
  nationality = type_string()
)

# Resubmit the previous question using a "structured" prompt

answer = chat$chat_structured(
  "Who was the first person to set foot on the moon?",
  type = type_person
)
answer
answer$name
answer$age

# Let's provide some documentation (otherwise "age" could be subjective)

type_person = type_object(
  name = type_string("The person's name"),
  age = type_integer("The person's age when they set foot on the moon"),
  nationality = type_string("The person's nationality")
)
chat$chat_structured(
  "Who was the first person to set foot on the moon?",
  type = type_person
)

## ===============================================
## Switch to slides

## ===============================================
## Section 2.5: Encoding images

# An image file called "safari.jpg" is attached.

image_filepath = file.path("chapter2/safari.jpg")

# Ask about the image

chat$chat(
  "What does the image show?",
  content_image_file(image_filepath)
)

# Use a structured query to pull out every unique species

type_animals = type_array(
  type_object(
    name = type_string("Name of the species"),
    weight = type_number("Average weight of the species in kilograms"),
    diet = type_string("Typical diet of the species"),
    lifespan = type_number("Average lifespan of the species in years")
  )
)

chat$chat_structured(
  "What are the unique animal species in this image?",
  content_image_file(image_filepath),
  type = type_animals
)

## ===============================================
## Your go!
# File: chapter2/2-exercises.R
# Sections: 2.4 - 2.5
# Time: 10 minutes
countdown::countdown(minutes = 10)

