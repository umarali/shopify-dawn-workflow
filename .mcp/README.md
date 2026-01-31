# Figma MCP Configuration

## Setup Instructions

### 1. Get Figma Access Token

1. Go to [Figma Account Settings](https://www.figma.com/settings)
2. Scroll to "Personal access tokens"
3. Click "Create new token"
4. Name it (e.g., "Claude MCP")
5. Copy the token (shown only once)

### 2. Set Environment Variable

Add to your shell profile (`~/.zshrc` or `~/.bashrc`):

```bash
export FIGMA_ACCESS_TOKEN="your-token-here"
```

Then reload:
```bash
source ~/.zshrc
```

### 3. Alternative: Use .env file

Create a `.env` file in the project root (already in .gitignore):

```
FIGMA_ACCESS_TOKEN=your-token-here
```

## Using Figma MCP with Claude

Once configured, you can ask Claude to:

- "Get the structure of my Figma file: [file-url]"
- "Extract the color styles from my Figma design"
- "Download the hero image from frame X"
- "List all components in my Figma file"

## Figma File URL Format

Figma URLs look like:
```
https://www.figma.com/file/XXXXXXXXX/File-Name
                         ^^^^^^^^^ This is the file key
```

## Available MCP Commands

| Command | Description |
|---------|-------------|
| `get_file` | Get full file structure and metadata |
| `get_file_nodes` | Get specific nodes by ID |
| `get_styles` | Extract color, text, effect styles |
| `get_components` | Get component definitions |
| `download_images` | Export images/assets |

## Troubleshooting

### "Invalid token" error
- Regenerate token in Figma settings
- Ensure no extra spaces in token

### "File not found" error
- Verify file URL is correct
- Ensure your Figma account has access to the file

### MCP server not starting
- Run `npx @anthropic/figma-mcp-server` manually to check for errors
- Ensure Node.js is installed (v18+)
