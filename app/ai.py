import re


# --------------------------------
# AI INFORMATION EXTRACTION
# --------------------------------
def extract_info(text: str):

    text_lower = text.lower()


    # -------------------------
    # LOCATION EXTRACTION
    # -------------------------
    cities = [
        "chennai",
        "bangalore",
        "mumbai",
        "delhi",
        "coimbatore",
        "hyderabad",
        "pune"
    ]

    location = None

    for city in cities:
        if city in text_lower:
            location = city
            break



    # -------------------------
    # PROPERTY TYPE EXTRACTION
    # -------------------------
    property_types = [
        "1bhk",
        "2bhk",
        "3bhk",
        "villa",
        "plot",
        "apartment"
    ]

    property_type = None

    for p in property_types:
        if p in text_lower:
            property_type = p
            break



    # -------------------------
    # BUDGET EXTRACTION
    # -------------------------
    budget = None

    budget_match = re.search(
        r"(\d+)\s*(lakh|lakhs|crore|crores)",
        text_lower
    )

    if budget_match:
        budget = budget_match.group()



    # -------------------------
    # URGENCY DETECTION
    # -------------------------
    urgency = "Low"

    if any(word in text_lower for word in [
        "urgent",
        "immediately",
        "asap",
        "quick"
    ]):
        urgency = "High"


    elif any(word in text_lower for word in [
        "soon",
        "early",
        "fast"
    ]):
        urgency = "Medium"



    # -------------------------
    # BUY / RENT INTENT
    # -------------------------
    intent = "Unknown"


    if any(word in text_lower for word in [
        "buy",
        "purchase",
        "looking for",
        "want",
        "need"
    ]):
        intent = "Buy"


    elif any(word in text_lower for word in [
        "rent",
        "lease"
    ]):
        intent = "Rent"



    return {

        "raw_text": text,

        "location": location,

        "property_type": property_type,

        "budget": budget,

        "urgency": urgency,

        "intent": intent

    }





# --------------------------------
# AI LEAD SCORING
# --------------------------------
def calculate_lead_score(lead):

    score = 0


    # Intent score
    if lead.get("intent") == "Buy":

        score += 30

    elif lead.get("intent") == "Rent":

        score += 15



    # Urgency score
    if lead.get("urgency") == "High":

        score += 30

    elif lead.get("urgency") == "Medium":

        score += 15



    # Budget score
    budget = lead.get("budget")


    if budget:

        if "crore" in budget:

            score += 30

        elif "lakh" in budget or "lakhs" in budget:

            score += 20



    # Property score
    if lead.get("property_type") in [
        "villa",
        "apartment",
        "3bhk"
    ]:

        score += 10



    # Temperature

    if score >= 70:

        temperature = "Hot"


    elif score >= 40:

        temperature = "Warm"


    else:

        temperature = "Cold"



    return {

        "lead_score": score,

        "lead_temperature": temperature

    }





# --------------------------------
# NAME EXTRACTION
# --------------------------------



def extract_name(text):

    # remove extra spaces
    text = text.strip()

    patterns = [
        r"my name is ([A-Za-z]+)",
        r"this is ([A-Za-z]+)",
        r"I am ([A-Za-z]+)",
        r"i am ([A-Za-z]+)"
    ]

    for pattern in patterns:

        match = re.search(
            pattern,
            text,
            re.IGNORECASE
        )

        if match:
            return match.group(1).capitalize()


    return "Unknown"


# --------------------------------
# SENTIMENT ANALYSIS
# --------------------------------
def analyze_sentiment(text):

    text = text.lower()


    positive_words = [
        "interested",
        "like",
        "good",
        "perfect",
        "want",
        "need",
        "buy",
        "looking"
    ]


    negative_words = [
        "not interested",
        "expensive",
        "cancel",
        "no"
    ]


    for word in negative_words:

        if word in text:

            return "Negative"



    for word in positive_words:

        if word in text:

            return "Positive"



    return "Neutral"





# --------------------------------
# AI FOLLOW UP RECOMMENDATION
# --------------------------------
def recommend_action(lead):

    if lead["lead_temperature"] == "Hot":

        if lead["sentiment"] == "Positive":
            return "Schedule Site Visit Immediately"

        return "Call Customer Today"

    elif lead["lead_temperature"] == "Warm":
        return "Follow up within 2 Days"

    return "Send Promotional Property Details"
# --------------------------------
# CUSTOMER SUMMARY GENERATION
# --------------------------------
def generate_summary(lead):


    name = lead.get("name") or "Customer"

    property_type = lead.get("property_type") or "property"

    location = lead.get("location") or "unknown location"

    budget = lead.get("budget") or "not mentioned"



    return (
        f"{name} is interested in a {property_type} "
        f"in {location} with a budget of {budget}. "
        f"Lead temperature is {lead.get('lead_temperature')}."
    )