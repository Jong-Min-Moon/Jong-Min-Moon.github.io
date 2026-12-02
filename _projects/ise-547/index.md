---
layout: project
title: "Applied Generative AI for Enterprises"
description: "Master's level course on Applied Generative Artificial Intelligence for Enterprises at USC."
img: assets/img/publication_preview/ise547.png
importance: 1
category: [coursework, cs, artificial intelligence]
content_type: coursework
type_indicator: "Coursework Overview & Enterprise AI Projects"
project_handle: ise-547
course_number: ISE-547
institution: USC Viterbi
course_level: Graduate
---

> [!NOTE]
> **Type Indicator:** Coursework Overview & Enterprise AI Projects

## Course Description
This course provides a comprehensive overview of Generative Artificial Intelligence and its real-world applications in enterprise settings.

## Core Modules & Topics
- **Large Language Models (LLMs):** Fine-tuning, quantization (QLoRA), in-context learning.
- **Retrieval-Augmented Generation (RAG):** Vector databases, hybrid search, document chunking strategy.
- **Prompt Engineering & Evaluation:** Systematic evaluation on TruthfulQA, benchmark design.
- **AI Agents & Tool Use:** Function calling, multi-agent orchestrations, code execution.
- **Enterprise Safety & Governance:** Privacy auditing, hallucination detection, guardrails.

---

# Related Posts

<div class="projects">
{% assign category_posts = site.categories['ise-547'] | reverse %}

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
