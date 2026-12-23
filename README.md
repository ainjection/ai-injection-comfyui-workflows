# AI Injection ComfyUI Workflows

ComfyUI workflows that run on a rented Runpod computer. Each one installs with a single line.

| Workflow | What it does |
|---|---|
| `1-talking-picture` | One picture in, a talking video with sound out (up to 15 seconds) |
| `2-new-scene` | A face picture and an outfit picture in, the same person in a brand new scene out |
| `3-music-maker` | Describe a style and write some words, and it makes a song or background music |

## Install

1. On Runpod, start a pod from the official **ComfyUI** template, version 0.48.0 or higher. Set COMFYUI_PASSWORD to 12 characters or more.
2. Open ComfyUI once in your browser.
3. In the pod's web terminal, paste the line for the workflow you want:

```
curl -sL https://raw.githubusercontent.com/ainjection/ai-injection-comfyui-workflows/main/install.sh | bash -s 1-talking-picture
```
```
curl -sL https://raw.githubusercontent.com/ainjection/ai-injection-comfyui-workflows/main/install.sh | bash -s 2-new-scene
```
```
curl -sL https://raw.githubusercontent.com/ainjection/ai-injection-comfyui-workflows/main/install.sh | bash -s 3-music-maker
```

4. Wait for ALL DONE, refresh ComfyUI, and open the workflow from the Workflows list.

To use a workflow on your own computer instead, open its `.json` file in ComfyUI and download the files listed in its `models.txt`.

## Credits and licences

- Workflows 1 and 2 are based on the official MiniMax H3 templates by [Comfy Org](https://github.com/Comfy-Org/workflow_templates) (MIT).
- Workflow 3 is based on the official [ACE-Step 1.5](https://github.com/ace-step/ACE-Step-1.5) template by Comfy Org. ACE-Step and the template are both MIT.
- The installer and our changes are MIT.
- The models have their own licences. The public MiniMax H3 licence does not cover the UK, EU, USA or South Korea: email api@minimax.io for permission first.
- Only use pictures of yourself, of people who have said yes, or of people made with AI.
