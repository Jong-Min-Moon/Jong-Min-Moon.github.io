---
layout: project
title: "Generalized Linear Mixed Models"
description: "Theory and data analysis methods for Generalized Linear Mixed Models (GLMM), extending regression to exponential families and random effects."
img: assets/img/publication_preview/glmm.png
importance: 2
category: [coursework, stat, applied statistics]
content_type: course_project
type_indicator: "Coursework Project (STA 6640 / Yonsei)"
project_handle: glmm
course_number: STA6640
institution: Yonsei University
course_level: Graduate
---

> [!NOTE]
> **Type Indicator:** Coursework Project (STA 6640 / Yonsei)

## Course Goals and Overview
This course covers the theory and data analysis methods of **Generalized Linear Mixed Models (GLMM)** taught by Prof. Seung-Ho Kang at Yonsei University. GLMM extends linear regression in two key directions:
1. **Response Variable Extension:** Extends from normal distributions to exponential family distributions (Logistic, Poisson, Negative Binomial).
2. **Predictor Variable Extension:** Includes fixed effects and random spatial/temporal effects.

## Analysis & Case Studies
- **Spatial Hierarchical Bayesian Modeling:** Application of Besag-York-Mollié (BYM2) CAR priors to disease mapping.
- **Longitudinal Data Analysis:** Random coefficient and covariance pattern models using SAS and R.
- **Count Data & Overdispersion:** Modeling rare health events with zero-inflated and Poisson/Negative Binomial GLMMs.

---

# Related Posts

<div class="projects">
{% assign category_posts = site.categories['glmm'] | reverse %}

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
