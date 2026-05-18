# MCP-Gitee Prompts Design

## Repository Overview
- **Repository**: mcp-gitee
- **Type**: Go MCP Server for Gitee API
- **Language**: Go
- **Framework**: Model Context Protocol (MCP)
- **Module Structure**:
  - `operations/` - Tool implementations for various Gitee operations
    - `repository/` - Repository management tools
    - `pulls/` - Pull request tools
    - `issues/` - Issue management tools
    - `comments/` - Comment tools
    - `notifications/` - Notification tools
    - `users/` - User tools
    - `types/` - Data type definitions
  - `utils/` - Utility functions
    - `gitee_client.go` - HTTP client for Gitee API
    - `errors.go` - Error types and constructors
    - `convert.go` - Type conversion utilities
    - `mcp.go` - MCP helper functions

---

## Prompts

### Prompt 1: Bug Fix - SafelyConvertToInt Type Handling
**Difficulty**: Easy
**Category**: Bug Fix / Debug
**Tech Stack**: Go, Type Conversion
**Module Tags**: utils/convert.go
**Prompt**:
```
In utils/convert.go, the SafelyConvertToInt function handles various types but doesn't handle boolean values. When a boolean (true/false) is passed, it falls through to the default case and returns an error. This is problematic because MCP sometimes passes boolean values where integers are expected. Please fix this by adding proper boolean handling - convert true to 1 and false to 0, similar to how other languages handle boolean-to-integer conversion.
```

### Prompt 2: Feature - Add Search Repositories Tool
**Difficulty**: Medium
**Category**: Feature Iteration
**Tech Stack**: Go, MCP, Gitee API
**Module Tags**: operations/repository/
**Prompt**:
```
In the operations/repository/ directory, I need to add a new tool called search_repositories that allows users to search for repositories on Gitee by keywords. Looking at the existing tools like list_user_repos.go, follow the same pattern to implement a new tool that:
1. Takes a 'q' parameter for search keywords
2. Takes optional 'page' and 'per_page' parameters for pagination
3. Uses the Gitee API endpoint /repos/search
4. Returns a list of repository objects

Reference the existing tool patterns in this directory and use the appropriate types from operations/types/repository.go.
```

### Prompt 3: Code Understanding - Tool Registration Flow
**Difficulty**: Easy
**Category**: Code Understanding & Analysis
**Tech Stack**: Go, MCP Server Architecture
**Module Tags**: main.go, operations/*/
**Prompt**:
```
Please analyze and explain the tool registration flow in main.go. Specifically:
1. How are tools registered with the MCP server?
2. What is the role of the addTool function and how does it interact with getEnabledToolsets?
3. How does toolset filtering (enable/disable) work?
4. Trace the flow from tool definition (e.g., ListUserReposTool) to actual handler registration.

Provide a clear explanation of the architecture.
```

### Prompt 4: Bug Fix - Null Pointer in GetDiffFilesHandler
**Difficulty**: Medium
**Category**: Bug Fix / Debug
**Tech Stack**: Go, Error Handling
**Module Tags**: operations/pulls/get_diff_files.go
**Prompt**:
```
In operations/pulls/get_diff_files.go, the GetDiffFilesHandleFunc function has a potential nil pointer dereference issue. When extracting the 'number' parameter from args, it uses a type assertion without checking if the value exists or if its type is correct. If 'number' is missing or has an unexpected type, the program will panic. Please fix this by:
1. Properly checking if 'number' exists before accessing it
2. Handling type assertion errors gracefully
3. Providing clear error messages to the user

Follow the pattern used in other handlers in this directory for consistency.
```

### Prompt 5: Refactoring - Improve Error Messages
**Difficulty**: Medium
**Category**: Code Refactoring
**Tech Stack**: Go, Error Handling
**Module Tags**: utils/errors.go
**Prompt**:
```
The error types in utils/errors.go could benefit from more detailed error messages. Currently, NewAPIError parses the response body but the error messages returned to users are generic. Please enhance the error handling to:
1. Include the actual API endpoint that failed
2. Include the HTTP method used
3. Provide more context about what went wrong
4. Consider adding a ToJSON method to GiteeError for better debugging output

Keep backward compatibility with existing code that depends on these error types.
```

### Prompt 6: Feature - Add Pagination Support to List Issues
**Difficulty**: Medium
**Category**: Feature Iteration
**Tech Stack**: Go, MCP, Pagination
**Module Tags**: operations/issues/list_issues.go
**Prompt**:
```
The list_issues.go tool currently supports basic pagination parameters but doesn't return pagination metadata. Modify the tool to:
1. Return pagination information (total_count, page, per_page) alongside the issues
2. Add support for a 'direction' parameter to sort issues by creation date (asc/desc)
3. Add support for 'state' parameter to filter by issue state (open/closed/all)
4. Update the response type to include pagination metadata

Look at the PagedResponse type in operations/types/basic.go and follow the same pattern used in other tools that return paginated results.
```

### Prompt 7: DevOps - Add Unit Tests for GiteeClient
**Difficulty**: Medium
**Category**: Testing
**Tech Stack**: Go, Unit Testing
**Module Tags**: utils/gitee_client.go
**Prompt**:
```
Create comprehensive unit tests for the GiteeClient in utils/gitee_client.go. The tests should cover:
1. NewGiteeClient initialization with different API bases
2. WithQuery option function
3. WithPayload option function
4. IsSuccess and IsFail methods with various status codes
5. HandleMCPResult method for successful and error responses
6. Authentication token retrieval from different sources

Use table-driven tests and mock the HTTP responses where appropriate. Follow Go testing conventions.
```

### Prompt 8: Analysis - Compare Refs Tool Deep Dive
**Difficulty**: Hard
**Category**: Code Understanding & Analysis
**Tech Stack**: Go, Git Operations
**Module Tags**: operations/repository/compare_refs.go
**Prompt**:
```
Analyze the compare_refs.go tool implementation and document:
1. How it handles different types of references (branches, tags, commits)
2. What the CompareResponse type contains and how it's used
3. How the API URL is constructed for different comparison scenarios
4. Any edge cases or limitations in the current implementation
5. How it differs from the GitHub/Gitee web UI comparison feature

Provide detailed comments in the code explaining the implementation details.
```

### Prompt 9: Feature - Add Per-Request Tool Filtering via Headers
**Difficulty**: Hard
**Category**: Feature Iteration
**Tech Stack**: Go, HTTP, MCP
**Module Tags**: main.go, utils/
**Prompt**:
```
According to the README, the project should support per-request tool filtering via HTTP headers (X-MCP-Enabled-Tools and X-MCP-Disabled-Tools) when using HTTP/SSE transport. Currently this feature is documented but not fully implemented. Please implement:
1. Header parsing logic in the HTTP server setup (around line 178-195 in main.go)
2. Integration with the existing getEnabledToolsets/getDisabledToolsets functions
3. Context propagation to pass header values to tool handlers
4. Update the README.md to document this feature with examples

The implementation should be backward compatible with existing stdio and SSE modes.
```

### Prompt 10: Bug Fix - Type Assertion Safety in Operations
**Difficulty**: Medium
**Category**: Bug Fix / Debug
**Tech Stack**: Go, Type Safety
**Module Tags**: operations/pull/*.go, operations/issues/*.go
**Prompt**:
```
Multiple handler functions in the operations directory perform type assertions on args["owner"] and args["repo"] without checking if they are strings. This can cause runtime panics. For example, in operations/pulls/create_pull.go:
```go
owner := args["owner"].(string)
repo := args["repo"].(string)
```

This pattern appears in several files. Please:
1. Create a helper function in utils/ to safely extract required string parameters
2. Update all affected handler files to use this helper
3. Return proper error messages when parameters are missing or have wrong types
4. Add checks for empty strings as well

Follow the CheckRequired pattern already in utils/mcp.go as a guide.
```

---

## Prompt Summary Table

| Index | Difficulty | Category | Tech Stack | Module Tags |
|-------|------------|----------|-----------|-------------|
| 1 | Easy | Bug Fix/Debug | Go, Type Conversion | utils/convert.go |
| 2 | Medium | Feature Iteration | Go, MCP, Gitee API | operations/repository/ |
| 3 | Easy | Code Understanding | Go, MCP Architecture | main.go, operations/*/ |
| 4 | Medium | Bug Fix/Debug | Go, Error Handling | operations/pulls/get_diff_files.go |
| 5 | Medium | Code Refactoring | Go, Error Handling | utils/errors.go |
| 6 | Medium | Feature Iteration | Go, MCP, Pagination | operations/issues/list_issues.go |
| 7 | Medium | Testing | Go, Unit Testing | utils/gitee_client.go |
| 8 | Hard | Code Understanding | Go, Git Operations | operations/repository/compare_refs.go |
| 9 | Hard | Feature Iteration | Go, HTTP, MCP | main.go, utils/ |
| 10 | Medium | Bug Fix/Debug | Go, Type Safety | operations/pull/*.go, operations/issues/*.go |

---

## Difficulty Distribution
- **Easy**: 2 prompts (1, 3)
- **Medium**: 6 prompts (2, 4, 5, 6, 7, 10)
- **Hard**: 2 prompts (8, 9)

## Category Distribution
- **Bug Fix/Debug**: 3 prompts (1, 4, 10)
- **Feature Iteration**: 3 prompts (2, 6, 9)
- **Code Understanding & Analysis**: 2 prompts (3, 8)
- **Code Refactoring**: 1 prompt (5)
- **Testing**: 1 prompt (7)
