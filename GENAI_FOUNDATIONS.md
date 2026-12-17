# GenAI Foundations Reflection

## Prompting Strategy
In this course, providing specific stack details, exact error messages, and concrete rubric goals produced much clearer results than broad questions. Iterating on prompts helped isolate specific routing, database, and UI issues.

**Concrete Course Example:**
- **Initial prompt:** "Fix my Rails routes."
- **Refined prompt:** "In Rails, `resources :posts` is configured for my blog, and I want the delete action on `/posts/:id` to send a DELETE request cleanly. What ERB helper and controller action should I use?"
- **Outcome:** Confirmed `button_to` with `method: :delete` and `PostsController#destroy` redirect cleanly back to `posts_path`.

## Responsible AI Use
I treated AI output as a draft to test and verify rather than blindly pasting code:
1. **Verification:** I ran and checked Rails routes, SQL queries, DynamoDB CLI commands, and Angular routes in Cloud9 and inspected the browser console for errors.
2. **Secrets & Privacy:** I avoided pasting credentials or secrets into prompts and kept sensitive files and keys out of Git using `.gitignore` and environment variables.
3. **Understanding:** I reviewed and adapted the implementation and database key choices in my own words.
