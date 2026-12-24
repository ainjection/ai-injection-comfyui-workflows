# AI Injection ComfyUI Workflows

ComfyUI workflows in two sets: ones for a rented Runpod computer (each installs with a single line), and ones for Comfy Cloud (nothing to install).

## For Runpod

| Workflow | What it does |
|---|---|
| `1-talking-picture` | One picture in, a talking video with sound out (up to 15 seconds) |
| `2-new-scene` | A face picture and an outfit picture in, the same person in a brand new scene out |
| `3-music-maker` | Describe a style and write some words, and it makes a song or background music |
| `4-long-talking-video` | One picture and one voice recording in, a talking video as long as the recording out |
| `5-long-take-director` | One long unbroken shot, made in pieces of up to 15 seconds. Redo or approve each piece before you make the next |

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
```
curl -sL https://raw.githubusercontent.com/ainjection/ai-injection-comfyui-workflows/main/install.sh | bash -s 4-long-talking-video
```
```
curl -sL https://raw.githubusercontent.com/ainjection/ai-injection-comfyui-workflows/main/install.sh | bash -s 5-long-take-director
```

4. Wait for ALL DONE, refresh ComfyUI, and open the workflow from the Workflows list.

To use a workflow on your own computer instead, open its `.json` file in ComfyUI and download the files listed in its `models.txt`.

Workflow 4 needs a node that isn't in the normal ComfyUI yet, so its installer switches the pod to a pinned test version of ComfyUI. Use it on a pod you delete afterwards, and don't install the others on the same pod after it.

## For Comfy Cloud

Download the `.json` file from the `comfy-cloud` folder and drop it onto the page at cloud.comfy.org. You need a paid Comfy Cloud plan.

| Workflow | What it does |
|---|---|
| Picture Maker | A face picture in, the same person in any scene you describe |
| Product Video | A face and a product photo in, a picture and a talking video of them with the product out |
| Character Studio | Words only: invents a person, then makes them talk |
| Character Swap | A new character does the moves from your video |
| Acted Voice | A voice sample and a script in, a voiceover with laughs, sighs and whispers out |

## Credits and licences

- Workflows 1 and 2 are based on the official MiniMax H3 templates by [Comfy Org](https://github.com/Comfy-Org/workflow_templates) (MIT).
- Workflow 3 is based on the official [ACE-Step 1.5](https://github.com/ace-step/ACE-Step-1.5) template by Comfy Org. ACE-Step and the template are both MIT.
- Workflow 4 is based on Kijai's test workflow for [LongCat Video Avatar](https://huggingface.co/Comfy-Org/LongCat-Video-Avatar) (MIT), from ComfyUI pull request 17831. ComfyUI itself is GPL-3.0.
- Workflow 5 is the example workflow from [PM GOAT Director](https://github.com/promptmastery/ComfyUI-PM-GOAT-Director) by promptmastery (MIT), unchanged. The installer downloads it from its author, along with [H3 Motion Context](https://github.com/NikoDemon80/ComfyUI-H3-Motion-Context) by NikoDemon80 (GPL-3.0) and [MMH3 UltimateUpscale](https://github.com/bbaudio-2025/Comfyui-MMH3-UltimateUpscale) by bbaudio-2025 (MIT).
- Product Video, Character Studio and Character Swap use MiniMax H3. Acted Voice uses Fish Audio through Comfy Cloud.
- The installer and our changes are MIT.
- The models have their own licences. The public MiniMax H3 licence does not cover the UK, EU, USA or South Korea: email api@minimax.io for permission first.
- Only use pictures of yourself, of people who have said yes, or of people made with AI.
