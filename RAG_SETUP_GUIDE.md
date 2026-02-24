# Marlo RAG System - Complete Setup Guide

## 🎯 Overview

Marlo now operates in **strict retrieval-only mode** using OpenAI's file search and vector stores. This ensures all answers are evidence-based and traceable to trusted sources.

## ✅ What's Been Implemented

### 1. **Strict Retrieval-Only Mode**
- ✅ System prompt enforces answering ONLY from retrieved documents
- ✅ Low temperature (0.3) for factual responses
- ✅ Mandatory References section in every response
- ✅ Automatic rejection when no relevant documents found
- ✅ No general knowledge or assumptions allowed

### 2. **OpenAI Vector Store Integration**
- ✅ File upload API for FAO, ICARDA, UNDP, WFP, GIZ, World Bank, ESCWA, IRENA, IFAD, IFPRI, UNEP, CNERGY documents
- ✅ Automatic vector store creation on first upload
- ✅ Document management interface

### 3. **RAG Audit Logging System**
- ✅ Captures every query and response
- ✅ Tracks retrieved documents and text chunks
- ✅ Extracts and validates citations
- ✅ Detects hallucination risk flags
- ✅ Accessible via debug dashboard

### 4. **Citation Validation**
- ✅ Automatic citation extraction from responses
- ✅ Format validation (Organization – Title (Year))
- ✅ Hallucination detection (vague language, missing references)
- ✅ Flags for fabricated citations

### 5. **Debug Dashboard**
- ✅ Real-time vector store status
- ✅ Document upload interface
- ✅ Query audit logs with expandable details
- ✅ Hallucination risk flag visualization

---

## 📋 Setup Instructions

### Step 1: Configure OpenAI API Key

Add your OpenAI API key to `.env`:

```bash
OPENAI_API_KEY=sk-proj-...
```

**How to get it:**
1. Go to https://platform.openai.com/api-keys
2. Click "Create new secret key"
3. Copy and paste into `.env`
4. Requires paid OpenAI account with credits

### Step 2: Upload Knowledge Base Documents

1. **Navigate to the RAG Debug Dashboard:**
   - Go to `/rag-debug` or click "RAG Debug" link on Ask Marlo page

2. **Upload Documents:**
   - Click "Upload Document" button
   - Select PDF, TXT, MD, DOC, or DOCX files
   - Supported sources: FAO, ICARDA, UNDP, WFP, GIZ, World Bank, ESCWA, IRENA, IFAD, IFPRI, UNEP, CNERGY materials
   - **Important:** Do NOT upload USAID documents (excluded per system rules)

3. **Configure Vector Store ID:**
   - After first upload, you'll receive a Vector Store ID
   - Add it to your `.env` file:
   ```bash
   OPENAI_VECTOR_STORE_ID=vs_...
   ```
   - Restart the dev server for changes to take effect

### Step 3: Verify RAG Status

1. Go to Ask Marlo page (`/ask-marlo`)
2. Check the RAG Status indicator:
   - ✅ Green = RAG enabled with documents
   - ⚠️ Yellow = Vector store configured but no documents
   - ⚠️ Yellow = RAG not configured (using general knowledge - not recommended)

---

## 🔍 How It Works

### Query Flow

1. **User asks a question** → Marlo receives query
2. **File search activated** → OpenAI searches vector store for relevant chunks
3. **Context retrieved** → Top matching text chunks extracted from documents
4. **Response generated** → Model answers ONLY using retrieved context
5. **Citations added** → Mandatory References section lists all sources
6. **Audit logged** → Query, retrieved docs, citations, and flags recorded

### Strict Retrieval Rules

Marlo is configured with these **non-negotiable rules**:

```
⚠️ CRITICAL RETRIEVAL-ONLY MODE ⚠️

1. ONLY answer using retrieved documents (no general knowledge)
2. If zero relevant documents found → respond: "The available sources do not provide enough information to answer this question."
3. NEVER fabricate citations, titles, years, or authors
4. EVERY answer MUST include References section
5. NO assumptions or speculation
```

### Response Structure (Enforced)

Every Marlo response follows this structure:

```
A. Executive Summary (2–4 sentences)
   - High-level overview from retrieved content only

B. Evidence-Based Explanation
   - Direct information from documents
   - Specific data points and findings

C. Actionable Insights / Recommendations (2–5 points)
   - Practical steps based on evidence

D. References (MANDATORY)
   • [Organization] – [Document Title] ([Year])
   • [Organization] – [Document Title] ([Year])
```

---

## 🛠️ Using the Debug Dashboard

### Accessing Logs

1. Navigate to `/rag-debug`
2. View recent query audit logs
3. Click any log to expand and see:
   - **Retrieved Documents:** Which files were used
   - **Text Chunks:** Actual passages extracted
   - **Citations Found:** References in the response
   - **Hallucination Risk Flags:** Warning indicators
   - **Response Preview:** Full text of Marlo's answer

### Hallucination Risk Flags

The system automatically detects:

- `NO_RETRIEVED_CONTENT` - No documents matched the query
- `VAGUE_LANGUAGE` - Generic phrases like "in general", "typically"
- `MISSING_REFERENCES_SECTION` - Response lacks mandatory citations
- `CITATION_ISSUE` - Format problems or potential fabrication

### Managing Documents

- **View uploaded files:** Check vector store file count
- **Upload new documents:** Add to knowledge base anytime
- **Monitor status:** Real-time vector store information

---

## ✨ Key Features

### 1. Zero Hallucination Design
- Max tokens limited to encourage concise, retrieval-based answers
- Temperature set to 0.3 (low creativity, high factuality)
- System prompt blocks general knowledge fallback
- Citation validation catches fabricated references

### 2. Full Transparency
- Every query logged with audit trail
- Retrieved chunks visible in debug mode
- Citation sources traceable
- Hallucination risks flagged automatically

### 3. Domain Expertise
Prioritizes:
- Water–energy–food (WEF) nexus systems
- Agricultural production & irrigation
- Climate resilience & adaptation
- Iraq and MENA regional context
- CNERGY's integrated solutions

### 4. Safety Rules
- No medical, legal, or financial advice
- No political opinions
- Explicit acknowledgment of data conflicts
- Encourages verification via references

---

## 📊 Testing & Validation

### Before Going Live

1. **Upload comprehensive knowledge base** (20+ documents recommended)
2. **Run 20-question QA test** (see `RAG_QA_TEST.md`)
3. **Review audit logs** for all test questions
4. **Verify citation accuracy** - check no fabricated sources
5. **Confirm rejection behavior** for out-of-scope questions

### Quality Checklist

- [ ] Vector store contains sufficient documents (10+ files minimum)
- [ ] All uploaded documents are from trusted sources
- [ ] No USAID documents in vector store
- [ ] OPENAI_VECTOR_STORE_ID configured in .env
- [ ] RAG Status shows green on Ask Marlo page
- [ ] Test queries return citations in correct format
- [ ] Out-of-scope queries properly rejected
- [ ] No hallucination risk flags on in-domain queries
- [ ] Audit logs accessible at /rag-debug

---

## 🚀 Production Recommendations

### 1. Environment Variables
```bash
# Required
OPENAI_API_KEY=sk-proj-...
OPENAI_VECTOR_STORE_ID=vs-...

# Optional (for advanced config)
OPENAI_MODEL=gpt-4o-mini  # or gpt-4o for higher quality
```

### 2. Document Management
- Keep vector store updated with latest reports
- Remove outdated documents annually
- Organize by source organization (FAO folder, UNDP folder, etc.)
- Track document versions and upload dates

### 3. Monitoring
- Review audit logs weekly
- Track hallucination risk flags
- Monitor citation quality
- Collect user feedback on answer accuracy

### 4. Scaling
- Current setup: In-memory audit logs (last 100 queries)
- For production: Store logs in database (Postgres/Supabase)
- Consider rate limiting for public access
- Monitor OpenAI API usage and costs

---

## 💡 Tips & Best Practices

### Document Upload
- **File formats:** PDF works best, then TXT/MD
- **Size limit:** OpenAI supports up to 512 MB per file
- **Optimal length:** 10-100 pages per document
- **Structure:** Well-formatted documents with clear sections

### Query Optimization
- Specific questions get better retrieval results
- Include context: "In Iraq, how can..." vs "How can..."
- Reference organizations: "According to FAO..." helps retrieval
- Avoid yes/no questions - ask for explanations

### Citation Quality
- Good: "FAO – Irrigation Water Management in Iraq (2023)"
- Bad: "According to a study..." (too vague)
- Bad: "Smith et al. (2020)" (academic format not used)

---

## 🔧 Troubleshooting

### RAG Status Shows Yellow/Warning
- **Issue:** OPENAI_VECTOR_STORE_ID not set
- **Fix:** Upload a document, copy Vector Store ID to .env, restart server

### No Citations in Response
- **Issue:** Hallucination or retrieval failure
- **Check:** Debug dashboard for retrieved documents
- **Fix:** Upload more relevant documents, rephrase query

### "Available sources do not provide information"
- **Expected behavior** when query is out of scope
- Indicates RAG is working correctly (not hallucinating)
- Consider: Is query relevant to agriculture/WEF nexus?

### High Hallucination Risk Flags
- **Review:** Audit log details in debug dashboard
- **Common causes:** Insufficient documents, vague queries
- **Fix:** Expand knowledge base, improve query specificity

---

## 📚 Next Steps

1. ✅ **Upload knowledge base** - Add 10-20 documents minimum
2. ✅ **Configure .env** - Set OPENAI_VECTOR_STORE_ID
3. ✅ **Run QA test** - Use 20-question test script (see RAG_QA_TEST.md)
4. ✅ **Review audit logs** - Check citation quality
5. ✅ **Go live** - Enable for users once validated

---

## 📞 Support

For questions or issues:
- Check audit logs at `/rag-debug`
- Review hallucination risk flags
- Verify vector store configuration
- Test with sample queries from QA test

**System Architecture:**
- RAG Library: `src/lib/openai-rag.ts`
- Chat API: `src/app/api/chat/route.ts`
- Upload API: `src/app/api/rag/upload/route.ts`
- Debug Dashboard: `src/app/rag-debug/page.tsx`
- RAG Indicator: `src/components/chat/rag-indicator.tsx`
