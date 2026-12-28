# 🚀 [Tips Hindawi](https://www.tipshindawi.com/) Challenge (November-December) 2026

> 🏆 This repository is my official submission for the [ **Tips Hindawi** ](https://www.tipshindawi.com/) **Challenge (November-December) 2026**.

## 👤 Participant

| Field            | Value                                |
| ---------------- | ------------------------------------ |
| Full Name        | Ahmed Zakaria (ID: 400), Abdelgalil Mohamed (ID: 401) |
| Project Name     | AI Document Intelligence System      |
| GitHub Username  | _add your GitHub username_           |
| Challenge Batch  | November-December 2026                       |
| Training Program | Large Language Models (LLMs) Program |
| Organization     | [**Edrak for Ai**](https://edrak4ai.com/en)                         |

---

# 📖 Project Overview

People often sign contracts without reading or understanding every page. Our project reads a document, explains it in simple words, and points out the risky parts.

You upload one or more PDFs, and then you can:

- **Summarize** a document into key points and risks
- **Ask** a question and see the page the answer came from
- **Compare** two documents, such as two offers for the same job

If the answer isn't in the document, the system is told to say so instead of guessing. It helps you understand a document, but it doesn't replace a lawyer.

---

# ✨ Features

* Summary, key points and risk levels (High, Medium, Low)
* Answers with page references, and any reference to a page that doesn't exist is removed
* "Not mentioned in the document" when there is no answer
* Side-by-side comparison of two documents
* Risk check for a single clause, with an optional fine-tuned model
* Clean JSON output from every task
* Works with PDFs and YouTube transcripts, in English or Arabic
* Web page made with Gradio, and an optional API

---

# 🛠️ Technologies Used

| Part | Tool | Learned in |
| ---- | ---- | ---------- |
| YouTube transcripts | youtube-transcript-api | Lab 1 |
| Quick summaries | BART (English), mBERT2mBERT (Arabic) | Lecture 2, Lab 1 |
| Reading PDFs and search (RAG) | LangChain, MiniLM embeddings, FAISS | Lecture 3, Lab 2 |
| Prompts and chains | LangChain | Chaining notebook |
| JSON output | StructuredOutputParser | Output parser notebook, Lab 3 |
| Main language model | Qwen2.5-7B-Instruct | Lab 3 |
| Fitting the model on a small GPU | 4-bit quantization with bitsandbytes | Quantization notebook |
| Clause risk checker | QLoRA fine-tuning with PEFT | Fine-tuning notebooks |
| API | FastAPI, ngrok | ngrok notebooks |
| Web page | Gradio | Added by us |

**How a question is answered**

```mermaid
flowchart LR
    A[PDF or YouTube] --> B[Split into chunks]
    B --> C[(FAISS database)]
    Q[Question] --> C
    C --> D[Best 4 chunks]
    D --> E[Qwen model]
    E --> F[Output parser]
    F --> G[Answer + page]
```

**Project files**

```
1_Document_Intelligence.ipynb    main project
2_FineTune_Risk_Checker.ipynb    optional fine-tuning
3_API_Client.ipynb               optional, calls the API from another computer
setup_windows.bat                creates the kernel on your PC
requirements.txt                 library versions
check_gpu.py                     tests the graphics card
sample_documents/                two fictional contracts and the Lab 2 PDF
data/                            clauses for training and testing
```

---

# ⚙️ Installation

**On your own PC (Windows, NVIDIA card with 8 GB)**

You need Anaconda, a recent NVIDIA driver and about 40 GB of free disk space.

1. Double-click `setup_windows.bat` and wait for it to finish. It creates the kernel and checks the GPU.
2. Open `1_Document_Intelligence.ipynb` in Jupyter or VS Code.
3. Choose the kernel **Document Intelligence (GPU)** and run the cells in order.

The notebook uses the 7B model if about 6.5 GB of GPU memory is free. Otherwise it switches to the 3B model.

**On Google Colab**

1. Open `1_Document_Intelligence.ipynb` in [Google Colab](https://colab.research.google.com).
2. Choose **Runtime → Change runtime type → T4 GPU**.
3. Run the install cell. If Colab asks you to restart the session, restart it and continue from step 2 of the notebook.
4. Run the other cells in order. When asked, upload the three PDFs from `sample_documents`.

The first run downloads about 15 GB for the 7B model, so it takes a while.

---

# 🚀 Usage

Run the notebook to the **Demo page** step and open the link it prints.

1. Pick a document, or add your own under **Add documents**.
2. Open a tab: **Summarize**, **Ask**, **Compare** or **Check a clause**.
3. Open **JSON output** to see the structured result.

Example questions for the sample contracts:

- Who owns the source code?
- How can the client cancel the hosting plan?
- Does the price include a mobile app? _(not in the document)_

**Optional fine-tuning:** run `2_FineTune_Risk_Checker.ipynb` on Colab (training the 7B model needs more than 8 GB) with the two files from `data`. Then put `clause_risk_adapter.zip` next to notebook 1 before loading the model.

**Optional API:** set `RUN_API = True` in the last cell of notebook 1, then use `3_API_Client.ipynb` on another computer.

---

# 📸 Demo

_Add screenshots of the Summarize, Ask and Compare tabs after running the project._

---

# 📈 Results

The main notebook includes 10 test questions with known answers. Three of them have no answer in the document, to check that the system doesn't guess.

| Test | Score |
| ---- | ----- |
| Question answering (10 questions) | _add after running_ |
| Risk checker before fine-tuning (12 clauses) | _add after running_ |
| Risk checker after fine-tuning (12 clauses) | _add after running_ |

**Limits**

- The test sets are small, so the scores are only a rough guide.
- We wrote the training clauses ourselves. They aren't legal advice.
- Scanned PDFs don't work because they contain images instead of text.

---

# 🔮 Future Improvements

* Read scanned PDFs using OCR
* Train the risk checker on real contracts reviewed by a lawyer
* Highlight the risky sentences inside the PDF

---

# 📚 About the Challenge

This project was developed as part of the [**Tips Hindawi**](https://www.tipshindawi.com/) **Challenge (November-December) 2026**.

[Tips Hindawi](https://www.tipshindawi.com/) is the internships department of [**Edrak for Ai**](https://edrak4ai.com/en), and the challenge encourages participants to build real-world projects, apply practical skills, and showcase their work through GitHub.

For more information about the challenge, training programs, and upcoming batches, visit the official [Tips Hindawi](https://www.tipshindawi.com/) website.

---

# 📄 License

This project is shared for educational and portfolio purposes.
