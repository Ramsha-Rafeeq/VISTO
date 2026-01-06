const functions = require("firebase-functions");
const axios = require("axios");

exports.translateText = functions.https.onRequest(async (req, res) => {
    // ✅ CORS (VERY IMPORTANT FOR WEB)
    res.set("Access-Control-Allow-Origin", "*");
    res.set("Access-Control-Allow-Methods", "POST, OPTIONS");
    res.set("Access-Control-Allow-Headers", "Content-Type");

    if (req.method === "OPTIONS") {
        return res.status(204).send("");
    }

    try {
        const { text, targetLanguage } = req.body;

        if (!text || !targetLanguage) {
            return res.status(400).json({
                error: "Missing text or targetLanguage",
            });
        }

        const response = await axios.post(
            "https://libretranslate.de/translate",
            {
                q: text,
                source: "auto",
                target: targetLanguage,
                format: "text",
            },
            {
                headers: {
                    "Content-Type": "application/json",
                    "Accept": "application/json",
                },
                timeout: 15000, // ⬅ avoids hanging fetch
            }
        );

        return res.status(200).json({
            translatedText: response.data.translatedText,
        });

    } catch (error) {
        console.error("Translation error:", error.message);
        return res.status(500).json({
            error: "Translation failed",
        });
    }
});
