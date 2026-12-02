---
layout: project
title: "Privacy-Preserving Machine Learning"
description: "Foundations of privacy-preserving machine learning, focusing on maximizing utility while protecting individual privacy against modern attacks."
importance: 1
category: [coursework, cs, differential privacy]
content_type: coursework
type_indicator: "Coursework & Curriculum Overview"
project_handle: csci-699-privacy
course_number: CSCI 699
institution: USC
course_level: Graduate
---

> [!NOTE]
> **Type Indicator:** Coursework & Curriculum Overview

## Course Description
This course focuses on the foundations of privacy-preserving machine learning. Personal data is being collected at an unprecedented scale by ML companies. While training ML models on confidential data can be highly beneficial, it also comes with significant privacy risks. This course addresses the dual challenge of maximizing the utility of machine learning models while protecting individual privacy. Topics covered include: differential privacy, private training of ML models, privacy attacks and audits, and federated/decentralized machine learning.

## Learning Objectives
1. Rigorously identify, reason about, and manage privacy risks in machine learning systems.
2. Design and implement algorithms that protect sensitive information while maximizing model utility.
3. Analyze and audit the privacy leakage of complex machine learning systems.
4. Evaluate cutting-edge research to undertake original research and address real-world privacy challenges.

## Syllabus & Weekly Modules

| Week | Topics/Daily Activities | Additional Readings | Deliverables |
| :--- | :--- | :--- | :--- |
| **Week 1** | **Theory:** Introduction to anonymity and data privacy; Data anonymization techniques; De-anonymization attacks.<br>**Practical:** Implement linkage attacks. | Zhang et al. 2020. *The Secret Revealer*<br>Haim et al. 2022. *Reconstructing Training Data* | Lab-1a, Lab-1b |
| **Week 2** | **Theory:** Differential Privacy; Randomized response; Laplace mechanism; Hypothesis testing interpretation.<br>**Practical:** Implement DP defenses. | Dong et al. 2019. *Gaussian Differential Privacy* | Homework 1 |
| **Week 3** | **Theory:** ML training; gradient descent; SGD.<br>**Practical:** SGD vs. Adam vs. DP-SGD on PyTorch. | Reddi et al. 2019. *On the Convergence of Adam and Beyond* | |
| **Week 4** | **Theory:** Private ML training; DP-SGD; Gaussian DP; Sub-sampling; Composition.<br>**Practical:** Opacus Library for private deep learning. | Abadi et al. 2016. *Deep Learning with Differential Privacy* | HW 2 out |
| **Week 5** | **Theory:** Practical Privacy auditing; Designing powerful membership inference attacks.<br>**Practical:** DP-auditing. | Tramer et al. 2022. *Debugging Differential Privacy*<br>Steinke et al. 2024. *Privacy Auditing with One Training Run* | HW 2 due |
| **Week 6** | **Theory:** Privacy in LLMs; RLHF/prompt engineering for privacy; Data stealing attacks; private in-context learning. | Shi et al. 2024. *Detecting Pretraining Data from LLMs*<br>Nasr et al. 2023. *Scalable Extraction of Training Data* | HW 3 out |
| **Week 7** | **Theory:** Unlearning algorithms; guarantees; Model editing and correcting.<br>**Practical:** Implement unlearning. | Izzo et al. 2021. *Approximate Data Deletion*<br>Meng et al. 2022. *Locating and Editing Factual Associations in GPT* | HW 3 due |
| **Week 8** | **Theory:** Decentralized privacy, Local DP.<br>Confidential Computing.<br>**Practical:** Comparing local vs. central DP. | Erlingsson et al. 2014. *RAPPOR*<br>Kasiviswanathan et al. 2011. *What Can We Learn Privately?* | |
| **Week 9** | **Theory:** Federated learning; challenges due to data heterogeneity, communication compression; Privacy attacks in FL. | Wang et al. 2021. *Field Guide to Federated Optimization*<br>Geiping et al. 2020. *Inverting Gradients* | |
| **Week 10** | **Theory:** Privacy in FL; Secure aggregation; Quantized DP.<br>**Practical:** DPFL vs. Local DP. | Bonawitz et al. 2022. *Federated Learning and Privacy* | |
| **Week 11** | **Theory:** Privacy in Practice; Incentives; Relation to Copyright law. | Brown et al. 2022. *What Does it Mean for a Language Model to Preserve Privacy?* | |
| **Weeks 12-15** | Student project presentations. | | Final Report due |

---

# Related Posts

<div class="projects">
{% assign category_posts = site.categories['csci-699'] | reverse %}

{% if category_posts.size > 0 %}
  {% assign all_tags = "" | split: "" %}
  {% for post in category_posts %}
    {% for tag in post.tags %}
      {% assign all_tags = all_tags | push: tag %}
    {% endfor %}
  {% endfor %}
  {% assign unique_tags = all_tags | uniq | sort %}

  <div class="project-filters">
      <button class="filter-btn active" data-filter="all">All</button>
      {% for tag in unique_tags %}
      <button class="filter-btn" data-filter="{{ tag }}">{{ tag }}</button>
      {% endfor %}
  </div>

  <div class="grid">
    <div class="grid-sizer"></div>
    {% for post in category_posts %}
      <div class="grid-item" data-category="{{ post.tags | jsonify | escape }}">
        {% if post.redirect -%}
        <a href="{{ post.redirect }}">
        {%- else -%}
        <a href="{{ post.url | relative_url }}">
        {%- endif %}
          <div class="card hoverable">
            <div class="card-body">
              <h2 class="card-title text-lowercase">{{ post.title }}</h2>
              <p class="card-text">{{ post.description }}</p>
              <div class="row ml-1 mr-1 p-0">
                {% for tag in post.tags %}
                  <span class="badge badge-secondary mr-1 mb-1">{{ tag }}</span>
                {% endfor %}
              </div>
            </div>
          </div>
        </a>
      </div>
    {% endfor %}
  </div>

  <script src="{{ '/assets/js/projects.js' | relative_url }}"></script>
{% else %}
  <p>No posts found for this course yet.</p>
{% endif %}
</div>
