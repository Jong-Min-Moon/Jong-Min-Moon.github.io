---
layout: project
title: "Machine Learning for/with Mixed-Integer Optimization"
description: "Ph.D. level course exploring the intersection of Machine Learning and Mixed-Integer Optimization, covering how MIO enhances ML and how ML improves MIO solvers."
importance: 2
category: [coursework, opt, optimization]
content_type: coursework
type_indicator: "Coursework & Curriculum Overview"
project_handle: ise-617
course_number: ISE 617 / CSCI 617
institution: USC Viterbi
course_level: Graduate (Doctoral)
semester: Spring 2026
---

> [!NOTE]
> **Type Indicator:** Coursework & Curriculum Overview

## Course Description
This course covers recent results combining Machine Learning (ML) / Artificial Intelligence (AI) and Mixed-Integer Optimization (MIO). It explores how MIO enhances AI methods in settings with scarce or unreliable data, high-stakes interpretability, and engineering systems. Conversely, it examines how ML improves MIO solvers through learned branching, cutting plane selection, and neural meta-heuristics.

## Learning Objectives
1. Formulate and solve AI/ML problems using MIO technology.
2. Apply different ML techniques in the context of mixed-integer optimization.
3. Read and write research papers at the intersection of AI/ML and MIO.

## Key Weekly Topics & Literature
*   **MIO for Robustness & Outliers:** Robust classification, conic quadratic outlier detection in time series.
*   **MIO for Graphical Models:** Quadratic optimization with indicators, graph decomposition.
*   **ML for MIP Branching & Cuts:** Learning to branch with GNNs, cutting plane selection via imitation learning.
*   **ML for Combinatorial Optimization:** Graph diffusion solvers (DIFUSCO), contrastive predict-and-search.

---

# Related Posts

<div class="projects">
{% assign category_posts = site.categories['ise-617'] | reverse %}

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

  <div class="post-list">
    {% for post in category_posts %}
      <div class="card-item post-list-item" data-category="{{ post.tags | jsonify | escape }}">
        {% if post.redirect -%}
        <a href="{{ post.redirect }}" class="post-link">
        {%- else -%}
        <a href="{{ post.url | relative_url }}" class="post-link">
        {%- endif %}
          <div class="card hoverable">
            <div class="card-body">
              <h3 class="card-title text-lowercase">{{ post.title }}</h3>
              <div class="post-date">{{ post.date | date: "%B %-d, %Y" }}</div>
              <p class="card-text">{{ post.description }}</p>
              <div class="row ml-1 mr-1 p-0 mt-3">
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
