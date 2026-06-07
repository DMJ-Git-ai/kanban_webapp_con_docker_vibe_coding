# Page snapshot

```yaml
- generic [ref=e1]:
  - button "Open Next.js Dev Tools" [ref=e7] [cursor=pointer]:
    - img [ref=e8]
  - alert [ref=e11]
  - generic [ref=e13]:
    - heading "Kanban Studio" [level=1] [ref=e14]
    - paragraph [ref=e15]: Sign in to your workspace
    - generic [ref=e16]:
      - generic [ref=e17]:
        - generic [ref=e18]: Username
        - textbox "Username" [active] [ref=e19]:
          - /placeholder: Enter username
      - generic [ref=e20]:
        - generic [ref=e21]: Password
        - textbox "Password" [ref=e22]:
          - /placeholder: Enter password
      - button "Sign In" [disabled] [ref=e23]
    - generic [ref=e24]:
      - paragraph [ref=e25]: "Demo credentials:"
      - paragraph [ref=e26]:
        - text: "Username:"
        - code [ref=e27]: user
      - paragraph [ref=e28]:
        - text: "Password:"
        - code [ref=e29]: password
      - button "Try Demo" [ref=e30] [cursor=pointer]
```