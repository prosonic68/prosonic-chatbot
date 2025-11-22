# How to Add Company Questions and Answers

## 📝 Ready to Share Your Questions!

I've created a knowledge base system for your chatbot. Now you can share your company questions and answers with me, and I'll add them to the chatbot!

## How to Add Questions

### Option 1: Share Questions Here (Easiest)
Just tell me:
- **Question:** What employees will ask
- **Answer:** What the chatbot should respond

Example:
> **Question:** What are the company working hours?
> **Answer:** Our working hours are Monday to Friday, 9 AM to 6 PM.

### Option 2: Edit the File Directly
1. Open `knowledge_base.json` in any text editor
2. Add your questions and answers in this format:
```json
{
  "question": "Your question here",
  "answer": "Your answer here"
}
```

## What Information Can You Add?

### ✅ Company Policies
- Working hours
- Time off policies
- Dress code
- Remote work policies

### ✅ Contact Information
- IT support
- HR contacts
- Department contacts
- Emergency contacts

### ✅ Procedures
- How to request time off
- How to report issues
- How to access company resources
- Onboarding procedures

### ✅ General Information
- Company benefits
- Office locations
- Department information
- Frequently asked questions

## Example Format

Just share your questions like this:

```
Q: What are the company working hours?
A: Monday to Friday, 9 AM to 6 PM.

Q: Who do I contact for IT support?
A: Email it-support@company.com or call extension 1234.

Q: How do I request time off?
A: Submit a request through the HR portal at least 2 weeks in advance.
```

## After Adding Questions

1. **Restart the chatbot** (stop and start `python app.py` again)
2. **Test it** by asking one of your questions
3. The chatbot will now use your company-specific information!

---

**Ready to share your questions? Just tell me them here, and I'll add them to the knowledge base!** 🚀

