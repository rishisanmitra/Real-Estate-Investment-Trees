# **Classifying High-Value Residential Investments Using Decision Trees (C5.0 & rpart)**

## **Project Overview**
This project explores how data analytics and decision tree algorithms can support **real estate investors** in identifying homes that are likely to exceed **$500,000 in value**.  
Using the **West Roxbury housing dataset**, I developed and compared two classification models — **C5.0** and **rpart** — to classify homes as either *high-value* or *standard-value*.  

The focus of this project was not just model accuracy but also **interpretability** and **practical decision support** — creating a model that investors or analysts could easily understand and apply to improve their property screening process.  
By combining predictive performance with explainability, this project demonstrates how **machine learning can enhance real-world real estate investment decisions**.

---

## **Objective / Business Problem**
Real estate recommerce and investment firms often rely on **experience-based appraisals** to identify valuable properties.  
These human-driven assessments can vary across analysts, leading to inconsistent valuations and missed opportunities in competitive markets.  

The key question was:  
> *Can we build a transparent, data-driven system to classify homes as high- or standard-value based on measurable property attributes?*

The goal of this project was to build a **decision-support system** that could:  
1. **Classify homes** as either high-value (≥ \$500K) or standard-value based on property features.  
2. **Compare two interpretable algorithms** — C5.0 and rpart — to determine which better supports use cases such as appraisal automation or investment targeting.  
3. **Provide explainable logic** that business teams can interpret and validate without deep technical expertise.  

By focusing on model interpretability, the project bridges predictive analytics with **practical real estate valuation**, allowing teams to understand *why* each classification is made.

---

## **Analytical Approach**
The **West Roxbury housing dataset** contains property-level details such as **living area, lot size, number of rooms, number of bathrooms, fireplaces, year built**, and **remodel type**.  

Before modeling, I performed data preparation steps to ensure fairness and avoid leakage:
- Removed direct valuation variables (`TOTAL.VALUE` and `TAX`) since they directly reflected the target variable.  
- Converted categorical variables such as `REMODEL` into factors.  
- Defined `CAT.VALUE` as the binary classification target (high-value vs. standard-value).  
- Split the dataset into **70% training** and **30% testing** sets using **stratified sampling** to preserve class balance.  

The class proportions were nearly identical across splits:
- Original data: 12.6% high-value homes  
- Training: 12.6%  
- Testing: 12.5%  

This ensured model stability and prevented class imbalance from biasing performance.

Two classification models were then trained:  
- **C5.0 Decision Tree** — an advanced rule-based algorithm known for precision and high recall.  
- **rpart Classification Tree** — a simpler recursive partitioning model ideal for visualization and explanation.  

All analysis was done in **R**, using libraries like `C50`, `rpart`, `caret`, `dplyr`, and `rattle`.

---

## **Technical Reading**
Both decision tree algorithms were trained to predict whether a property is valued above \$500K.  

The **C5.0 model** generated a set of interpretable “if–then” rules, ideal for understanding **why** a home is classified as high-value.  
The **rpart model** used recursive partitioning and was visualized using `fancyRpartPlot()` to highlight the most significant splits (e.g., lot size, remodel status).  

Both models prioritize **transparency over complexity**, aligning with real estate business needs for **explainable AI** rather than black-box predictions.

### **C5.0 Decision Tree Visualization**
The C5.0 tree offered granular segmentation, capturing subtle interactions between variables like *living area*, *lot size*, and *remodel status*.  
This structure makes it easy to trace how property features drive classification.

![C5.0 Decision Tree](Visuals/c50_tree_plot.png)

### **rpart Decision Tree Visualization**
The rpart tree was slightly simpler but highly interpretable, offering clear “if–then” logic that reflects how appraisers typically assess properties.  
This makes it ideal for team discussions or quick visual summaries.

![rpart Decision Tree](Visuals/rpart_tree_plot.png)

---

## **Evaluation Metrics & Results**
Both models performed strongly, with each offering distinct advantages depending on business priorities.

| Model | Accuracy | Sensitivity (Recall) | Specificity | Balanced Accuracy | Kappa |
|:------|:---------:|:--------------------:|:------------:|:-----------------:|:------:|
| **C5.0 Tree** | 0.939 | **0.685** | 0.975 | **0.830** | **0.703** |
| **rpart Tree** | 0.937 | 0.644 | **0.980** | 0.812 | 0.687 |

Both achieved **over 93% accuracy** with high agreement (Kappa > 0.68).  
However, the **C5.0 model** slightly outperformed the rpart model in **recall** and **balanced accuracy**, making it better at identifying high-value homes — the class most critical to investors.  
The **rpart model** had slightly higher **specificity**, meaning it produced fewer false positives (avoiding overvalued classifications).

In practice:  
- **C5.0 →** Best for aggressive investment screening (captures more high-value homes).  
- **rpart →** Best for conservative appraisals (reduces overvaluation risk).  

For detailed confusion matrices, refer to:  
📄 `Results/confusion_matrix_results.txt`

---

## **Key Insights & Business Implications**
Several consistent insights emerged across both models:  
- **Living area and lot size** were dominant predictors — larger homes consistently aligned with high-value classifications.  
- **Remodel status** had a major impact: recently remodeled homes had significantly higher probabilities of being high-value, supporting **renovation-led investment strategies**.  
- Secondary attributes like **bathroom count**, **fireplaces**, and **year built** refined borderline cases, highlighting smaller design factors that influence perceived value.  

From a strategic standpoint:
- The **C5.0 model** can be used for **automated lead generation**, flagging properties that meet the high-value profile.  
- The **rpart model** serves as a **training and alignment tool** for appraisal teams, ensuring consistent valuation logic across analysts.  

By integrating both models into valuation workflows, real estate firms can **balance profit potential with risk management**, replacing subjective judgment with **data-driven consistency**.  
These insights demonstrate how predictive modeling transforms traditional appraisals into **quantitative, explainable, and repeatable systems** — enhancing decision quality and operational transparency.

---

## **Skills Demonstrated / Key Takeaways**
This project integrates **machine learning, statistical reasoning, and business strategy** in a practical real estate setting.  

**Technical competencies demonstrated:**
- Data preprocessing and leakage prevention  
- Training and tuning interpretable models in R (`C5.0`, `rpart`, `caret`, `dplyr`, `rattle`)  
- Model evaluation using confusion matrices, recall, specificity, and balanced accuracy  
- Visualization of decision logic for business communication  

**Business takeaways:**
- Data-driven models can reduce human subjectivity in property valuation.  
- Interpretable AI frameworks like decision trees enable **trustworthy automation**.  
- The balance between recall and specificity directly maps to real-world trade-offs between **profit potential and appraisal caution**.  

This project illustrates how data science can bridge analytical precision and real estate strategy — turning data into **clear, actionable investment intelligence**.

---

## **Conclusion and Next Steps**
This analysis confirms that **decision tree algorithms** can accurately and transparently classify homes as high- or standard-value based on physical features alone.  
Among the two models, the **C5.0 algorithm** achieved the strongest recall and balanced accuracy, making it the preferred model for identifying high-value properties at scale.

**Next steps include:**
- Expanding the dataset to include **neighborhood and market-trend variables** (e.g., proximity to amenities, sales velocity).  
- Building a **web-based dashboard** for automated property classification and visualization.  
- Establishing **periodic retraining** to maintain model accuracy as housing market trends evolve.  

This project lays a strong analytical foundation for **evidence-based real estate appraisal**, blending data science with market expertise to drive smarter and more consistent investment decisions.

---

## Author

**Rishi Sanmitra Pillutla**  
Aspiring Data Analyst | Passion for Turning Data into Insights | Transforming Data into Business Solutions

🔗 [LinkedIn](https://www.linkedin.com/in/rishisanmitra/)  
🔗 [DataSciencePortfol.io](https://www.datascienceportfol.io/rishisanmitra12)