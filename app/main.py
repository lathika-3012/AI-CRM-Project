import os
from datetime import datetime
# -------------------------
# FFmpeg PATH FIX
# -------------------------
os.environ["PATH"] += os.pathsep + r"C:\Users\lathi\Downloads\ffmpeg-8.1.1-essentials_build\ffmpeg-8.1.1-essentials_build\bin"


from fastapi import FastAPI, UploadFile, File
import whisper
import shutil


from app.ai import (
    extract_info,
    calculate_lead_score,
    extract_name,
    analyze_sentiment,
    recommend_action,
    generate_summary
)

from app.database import leads_collection



app = FastAPI()



# -------------------------
# LOAD WHISPER MODEL
# -------------------------
model = whisper.load_model("base")



# -------------------------
# HOME
# -------------------------
@app.get("/")
def home():

    return {
        "message": "AI CRM Running"
    }





# -------------------------
# EXTRACT TEXT ANALYSIS
# -------------------------
@app.post("/extract")
def extract(data: dict):

    text = data["text"]

    result = extract_info(text)

    return {
        "result": result
    }





# -------------------------
# SAVE LEAD
# -------------------------
@app.post("/save-lead")
def save_lead(data: dict):

    text = data["text"]


    lead = extract_info(text)


    score = calculate_lead_score(lead)

    lead.update(score)


    lead["name"] = extract_name(text)


    lead["sentiment"] = analyze_sentiment(text)


    lead["next_action"] = recommend_action(
        lead["lead_temperature"]
    )


    lead["summary"] = generate_summary(lead)



    inserted = leads_collection.insert_one(lead)


    lead["_id"] = str(inserted.inserted_id)



    return {

        "message": "Lead Saved Successfully",

        "lead": lead

    }





# -------------------------
# GET LEADS
# -------------------------
@app.get("/leads")
def get_leads():

    leads = []


    for lead in leads_collection.find():

        lead["_id"] = str(lead["_id"])

        leads.append(lead)



    return {

        "total_leads": len(leads),

        "leads": leads

    }





# -------------------------
# ANALYZE CALL
# -------------------------
@app.post("/analyze-call")
def analyze_call(data: dict):

    transcript = data["transcript"]


    result = extract_info(transcript)


    return {

        "call_analysis": result

    }





# -------------------------
# DASHBOARD
# -------------------------
@app.get("/dashboard")
def dashboard():


    total = leads_collection.count_documents({})


    hot = leads_collection.count_documents(
        {"lead_temperature":"Hot"}
    )


    warm = leads_collection.count_documents(
        {"lead_temperature":"Warm"}
    )


    cold = leads_collection.count_documents(
        {"lead_temperature":"Cold"}
    )


    return {

        "total_leads": total,

        "hot_leads": hot,

        "warm_leads": warm,

        "cold_leads": cold

    }





# -------------------------
# SEARCH
# -------------------------
@app.get("/search/{name}")
def search_lead(name:str):

    results=[]


    for lead in leads_collection.find(
        {
            "name":{
                "$regex":name,
                "$options":"i"
            }
        }
    ):

        lead["_id"]=str(lead["_id"])

        results.append(lead)



    return {

        "count":len(results),

        "results":results

    }





# -------------------------
# UPDATE STAGE
# -------------------------
@app.put("/update-stage/{name}")
def update_stage(name:str,data:dict):

    stage=data["stage"]


    leads_collection.update_one(

        {
            "name":{
                "$regex":name,
                "$options":"i"
            }
        },

        {
            "$set":{
                "recommended_stage":stage
            }
        }

    )


    return {

        "message":"Stage Updated Successfully",

        "new_stage":stage

    }





# -------------------------
# HOT LEADS
# -------------------------
@app.get("/hot-leads")
def hot_leads():

    leads=[]


    for lead in leads_collection.find(
        {
            "lead_temperature":"Hot"
        }
    ):

        lead["_id"]=str(lead["_id"])

        leads.append(lead)



    return {

        "count":len(leads),

        "hot_leads":leads

    }





# -------------------------
# VOICE TO TEXT + AI + SAVE
# -------------------------
from datetime import datetime


@app.post("/voice-to-text/")
async def voice_to_text(file: UploadFile = File(...)):

    temp_file = f"temp_{file.filename}"

    try:

        # Save audio temporarily
        with open(temp_file, "wb") as buffer:
            shutil.copyfileobj(file.file, buffer)


        # Convert voice to text
        result = model.transcribe(temp_file)

        text = result["text"]


        # AI extraction
        analysis = extract_info(text)


        # Lead score
        score = calculate_lead_score(analysis)

        analysis.update(score)


        # Extra CRM details
        analysis["name"] = extract_name(text)

        analysis["sentiment"] = analyze_sentiment(text)

        analysis["next_action"] = recommend_action(analysis)

        analysis["summary"] = generate_summary(analysis)


        # NEW CRM FIELDS

        analysis["call_transcript"] = text

        analysis["audio_file"] = file.filename

        analysis["follow_up_status"] = "Pending"

        analysis["created_at"] = datetime.now().strftime(
            "%Y-%m-%d %H:%M:%S"
        )


        # Save MongoDB

        inserted = leads_collection.insert_one(analysis)


        analysis["_id"] = str(inserted.inserted_id)


        return {

            "message":"Voice Lead Saved Successfully",

            "transcript":text,

            "lead":analysis

        }


    except Exception as e:

        return {
            "error":str(e)
        }


    finally:

        if os.path.exists(temp_file):
            os.remove(temp_file)
@app.get("/dashboard-analytics")
def dashboard_analytics():

    total = leads_collection.count_documents({})

    hot = leads_collection.count_documents(
        {"lead_temperature": "Hot"}
    )

    warm = leads_collection.count_documents(
        {"lead_temperature": "Warm"}
    )

    cold = leads_collection.count_documents(
        {"lead_temperature": "Cold"}
    )

    positive = leads_collection.count_documents(
        {"sentiment": "Positive"}
    )

    negative = leads_collection.count_documents(
        {"sentiment": "Negative"}
    )

    pending = leads_collection.count_documents(
        {"follow_up_status": "Pending"}
    )

    completed = leads_collection.count_documents(
        {"follow_up_status": "Completed"}
    )

    return {
        "total_leads": total,
        "lead_temperature": {
            "Hot": hot,
            "Warm": warm,
            "Cold": cold
        },
        "sentiment": {
            "Positive": positive,
            "Negative": negative
        },
        "follow_up": {
            "Pending": pending,
            "Completed": completed
        }
    } 
@app.get("/location-summary")
def location_summary():

    pipeline = [
        {
            "$group": {
                "_id": "$location",
                "count": {"$sum": 1}
            }
        }
    ]

    result = list(leads_collection.aggregate(pipeline))

    return {"locations": result}
@app.get("/pending-followups")
def pending_followups():

    leads = []

    for lead in leads_collection.find(
        {"follow_up_status": "Pending"}
    ):
        lead["_id"] = str(lead["_id"])
        leads.append(lead)

    return {
        "count": len(leads),
        "pending_followups": leads
    }
@app.put("/complete-followup/{name}")
def complete_followup(name: str):

    result = leads_collection.update_one(
        {"name": {"$regex": f"^{name}$", "$options": "i"}},
        {"$set": {"follow_up_status": "Completed"}}
    )

    if result.modified_count == 0:
        return {
            "message": "Lead not found or already completed"
        }

    return {
        "message": "Follow-up marked as completed"
    }