---
layout: project
title: "High-Dimensional Statistics and Modern Inference"
description: "Doctoral-level course on high-dimensional statistical inference covering penalized regression, knockoffs, random matrix theory, network inference, nonparametric methods, and agentic AI applications."
importance: 2
category: [coursework, stat, high-dimensional statistics]
content_type: coursework
type_indicator: "Coursework & Curriculum Overview"
project_handle: dso-607
course_number: DSO 607
institution: USC Marshall
course_level: Graduate
---

> [!NOTE]
> **Type Indicator:** Coursework & Curriculum Overview

## Course Description
This course develops the mathematical and statistical foundations of high-dimensional inference, where the number of parameters can vastly exceed the sample size. Topics span classical penalized regression (Lasso, ridge, SCAD, MCP), post-selection inference, the knockoff filter for false discovery rate control, random matrix theory, network inference and graph neural networks, nonparametric and LLM-powered inference, and agentic AI systems.

## Learning Objectives
1. Derive and analyze high-dimensional penalized estimators and characterize their statistical properties under sparsity and restricted eigenvalue conditions;
2. Apply post-selection inference and knockoff-based methods to achieve valid, finite-sample false discovery rate control in high-dimensional variable selection;
3. Use random matrix theory to study spectral behavior of large covariance matrices and connect these tools to deep representation learning;
4. Conduct statistical inference on network data via stochastic block models, membership-profile methods, and graph neural networks;
5. Evaluate nonparametric and LLM-powered inference frameworks—including prediction-powered inference and conformal methods;
6. Integrate course methods into agentic AI pipelines and identify open research questions.

## Modules & Topics

* **Knockoffs Inference I:** Model-X Knockoffs, exchangeability, FDR control, feature selection in high dimensions.
* **Knockoffs Inference II:** Deep Knockoffs, non-linear generators, time-series knockoffs, privacy constraints.
* **Random Matrix Theory:** Spectral limits, spiked models, representation geometry, neural collapse.
* **Network Inference & GNNs:** Stochastic block models, dynamic networks, message passing, graph neural networks.
* **Nonparametric & LLM Inference:** Prediction-powered inference, conformal methods, LLM output uncertainty quantification.
* **Agentic AI:** Autonomous agents, planning, statistical validation, reliability and governance.

---

# Related Posts

<div class="projects">
{% assign category_posts = site.categories['dso-607'] | reverse %}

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
