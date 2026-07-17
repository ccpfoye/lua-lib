# Data Structures
A guide to using the data structures in this directory.

## Queue

A queue follows the FIFO pattern (first in, first out).

```lua
    queue = require "queue"

    -- Create a queue
    q = queue()

    -- enqueue a value
    q:enqueue("hello")

    -- peek at the value
    q:peek() -- will print/return "hello"
    
    -- check if the queue is empty
    q:empty() --returns a boolean

    -- dequeue an object
    q:dequeue() -- returns "hello", nothing in the queue now

    -- clear the queue
    q:clear()

    -- Can also iterate through the queue without dequeueing
    for position, value in q:iterate() do
        print(position, value)
    end
```

## Stack

A stack follows the LIFO pattern (last in, first out).

```lua
    stack = require "stack"

    -- create a stack
    s = stack()

    -- push a value
    s:push("hello")

    -- peek at next value
    s:peek() -- will print "hello"

    -- check if empty
    s:empty() -- returns a boolean

    -- Pop value
    s:pop() -- returns "hello", nothing in stack now

    -- Clear stack
    s:clear()

    -- Can iterate through the stack without popping
    for position, value in s:iterate() do
        print(position, value)
    end
    
```
