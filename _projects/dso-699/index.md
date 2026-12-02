---
layout: project
title: "Modern Statistical Inference"
description: "Ph.D. level course on Modern Statistical Inference, focusing on high-dimensional settings and statistical learning theory."
img: assets/img/publication_preview/dso699.png
importance: 3
category: [coursework, stat, high-dimensional statistics]
content_type: coursework
type_indicator: "Coursework & Research Overview"
project_handle: adel_inference
course_number: DSO 699
institution: USC Marshall
course_level: Graduate
lecturer: Adel Javanmard
semester: Fall 2023
---

> [!NOTE]
> **Type Indicator:** Coursework & Research Overview

## Course Description
Ph.D. level lecture course exposing students to modern ideas in statistical theory taught by Prof. Adel Javanmard. In the modern big data era, we collect fine-grained information that allows us to fit feature-rich models. Our emphasis is on statistical inference for high-dimensional settings where there are significantly more variables than observations ($p \gg n$).

## Topics Covered
*   **Testing in High Dimensions:** Bonferroni's method, Fisher's test, higher criticism.
*   **Multiple Testing:** Family-wise error rate (FWER), False discovery rate (FDR), online control of FDR.
*   **Conformal Prediction:** Conformalized quantile regression and coverage guarantees.
*   **Conditional Randomization Test:** Accounting for confounding factors in high dimensions.
*   **Gaussian Comparison Inequalities:** Slepian's inequality, Gaussian interpolation, Gordon's theorem.
*   **Asymptotic Behavior of M-Estimators:** Precise asymptotic characterizations using Gaussian process bounds.

---

# Related Posts

<div class="projects">
{% assign category_posts = site.categories['adel_inference'] | reverse %}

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
