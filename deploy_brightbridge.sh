#!/bin/bash
# Update system and install Apache
sudo yum update -y
sudo yum install -y httpd

# Change directory to web root
cd /var/www/html

# Create index.html with BrightBridge NGO content
cat << 'EOF' > index.html
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>BrightBridge NGO</title>
    <link
      rel="stylesheet"
      href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
    />
    <style>
      * { box-sizing: border-box; margin: 0; padding: 0; }
      body { font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif; background: linear-gradient(135deg, #e6f0ff, #ffffff); color: #333; line-height: 1.6; }
      a { text-decoration: none; }

      header { background: linear-gradient(135deg, #0099ff, #66ccff); color: white; text-align: center; padding: 60px 20px; border-bottom-left-radius: 50% 20%; border-bottom-right-radius: 50% 20%; box-shadow: 0 8px 25px rgba(0, 0, 0, 0.2); transition: all 0.3s ease; }
      header:hover { transform: scale(1.02); }
      header h1 { font-size: 3rem; margin-bottom: 10px; text-shadow: 1px 1px 5px rgba(0, 0, 0, 0.2); }
      header p { font-size: 1.4rem; opacity: 0.9; }

      nav { display: flex; justify-content: center; background: #007acc; padding: 12px 0; position: sticky; top: 0; z-index: 1000; box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1); }
      nav a { color: #fff; margin: 0 15px; font-weight: 600; display: flex; align-items: center; gap: 5px; padding: 8px 12px; border-radius: 10px; transition: 0.3s; }
      nav a:hover { background: rgba(255, 255, 255, 0.2); transform: scale(1.05); }

      section { max-width: 900px; margin: 50px auto; padding: 40px 30px; background: rgba(255, 255, 255, 0.25); backdrop-filter: blur(15px); border-radius: 20px; box-shadow: 0 10px 35px rgba(0, 0, 0, 0.1); transition: transform 0.3s ease, box-shadow 0.3s ease; }
      section:hover { transform: translateY(-5px); box-shadow: 0 15px 40px rgba(0, 0, 0, 0.15); }
      section h2 { color: #007acc; font-size: 2rem; margin-bottom: 25px; display: flex; align-items: center; gap: 12px; text-shadow: 0 1px 3px rgba(0, 0, 0, 0.1); }
      section p { font-size: 1.1rem; line-height: 1.8; }

      .programs { display: flex; flex-direction: column; gap: 15px; }
      input[type="radio"] { display: none; }
      .program-card { border-radius: 20px; overflow: hidden; cursor: pointer; transition: all 0.3s ease; background: rgba(0, 191, 255, 0.25); backdrop-filter: blur(10px); border-left: 5px solid #007acc; box-shadow: 0 8px 25px rgba(0, 0, 0, 0.05); }
      .program-card label { display: flex; align-items: center; gap: 15px; padding: 20px; font-size: 1.2rem; font-weight: bold; transition: background 0.3s ease, transform 0.3s ease; }
      .program-card:hover label { background: rgba(0, 153, 255, 0.2); transform: scale(1.02); }
      .program-card .content { max-height: 0; padding: 0 20px; overflow: hidden; font-size: 1rem; line-height: 1.5; transition: max-height 0.5s ease, padding 0.5s ease; }
      input[type="radio"]:checked + label + .content { max-height: 220px; padding: 15px 20px; }

      .contact-info p { margin: 10px 0; display: flex; align-items: center; gap: 10px; font-size: 1.1rem; }

      .about-me { max-width: 800px; margin: 50px auto; padding: 40px 30px; background: linear-gradient(135deg, #66ccff, #007acc); border-radius: 25px; color: white; display: flex; flex-direction: column; align-items: center; text-align: center; gap: 15px; box-shadow: 0 12px 35px rgba(0, 0, 0, 0.15); transition: transform 0.3s ease; }
      .about-me:hover { transform: scale(1.02); }
      .about-me .icon { font-size: 120px; margin-bottom: 20px; text-shadow: 1px 1px 8px rgba(0, 0, 0, 0.3); }
      .about-me h3 { font-size: 2rem; margin-bottom: 10px; display: flex; align-items: center; justify-content: center; gap: 10px; }
      .about-me p { font-size: 1.1rem; display: flex; align-items: center; justify-content: center; gap: 10px; }
      .about-me a { color: white; transition: 0.3s; }
      .about-me a:hover { color: #ffd700; }

      footer { text-align: center; background: #007acc; color: white; padding: 30px 10px; font-size: 1rem; margin-top: 60px; }

      @media (max-width: 600px) { header h1 { font-size: 2.2rem; } section, .about-me { padding: 25px 15px; } .about-me .icon { font-size: 100px; } }
    </style>
  </head>
  <body>
    <header>
      <h1><i class="bi bi-lightning-charge-fill"></i> BrightBridge NGO</h1>
      <p><i class="bi bi-heart-fill"></i> Lighting Paths, Changing Lives</p>
    </header>
    <nav>
      <a href="#about"><i class="bi bi-info-circle-fill"></i> About</a>
      <a href="#mission"><i class="bi bi-bullseye"></i> Mission</a>
      <a href="#programs"><i class="bi bi-list-task"></i> Programs</a>
      <a href="#contact"><i class="bi bi-envelope-fill"></i> Contact</a>
      <a href="#about-me"><i class="bi bi-person-fill"></i> About Me</a>
    </nav>
    <section id="about">
      <h2><i class="bi bi-info-circle-fill"></i> About Us</h2>
      <p>BrightBridge NGO works to transform communities through education, healthcare, and sustainable development. We create opportunities that empower individuals and bring hope for a brighter future.</p>
    </section>
    <section id="mission">
      <h2><i class="bi bi-bullseye"></i> Our Mission</h2>
      <p>To deliver impactful change by supporting children’s education, family health, women empowerment, and environmental sustainability—building a world of equality and opportunity.</p>
    </section>
    <section id="programs">
      <h2><i class="bi bi-list-task"></i> Our Programs</h2>
      <div class="programs">
        <div class="program-card"><input type="radio" name="program" id="edu" /><label for="edu"><i class="bi bi-book-half"></i> Education for All</label><div class="content">Free learning centers, scholarships, digital literacy, and mentorship programs to empower students in underprivileged communities.</div></div>
        <div class="program-card"><input type="radio" name="program" id="health" /><label for="health"><i class="bi bi-heart-pulse-fill"></i> Health First</label><div class="content">Medical camps, health check-ups, awareness sessions, and essential healthcare services for families and children.</div></div>
        <div class="program-card"><input type="radio" name="program" id="women" /><label for="women"><i class="bi bi-gender-female"></i> Women Empowerment</label><div class="content">Vocational training, entrepreneurship workshops, self-help groups, and mentoring programs to strengthen women economically and socially.</div></div>
        <div class="program-card"><input type="radio" name="program" id="env" /><label for="env"><i class="bi bi-tree-fill"></i> Environment Care</label><div class="content">Tree plantation drives, clean-up campaigns, recycling initiatives, and environmental awareness programs for sustainable living.</div></div>
      </div>
    </section>
    <section id="contact">
      <h2><i class="bi bi-envelope-fill"></i> Contact Us</h2>
      <div class="contact-info">
        <p><i class="bi bi-envelope"></i> Email: contact@brightbridge.org</p>
        <p><i class="bi bi-telephone-fill"></i> Phone: +91 9876543210</p>
        <p><i class="bi bi-geo-alt-fill"></i> Address: 456, Sunshine Avenue, Pune, India</p>
      </div>
    </section>
    <section class="about-me" id="about-me">
      <i class="bi bi-person-circle icon"></i>
      <h3><i class="bi bi-person-fill"></i> Atharv Trigune</h3>
      <p><i class="bi bi-envelope-fill"></i> Email: <a href="mailto:atharvtrigune4235@gmail.com">atharvtrigune4235@gmail.com</a></p>
      <p><i class="bi bi-telephone-fill"></i> Phone: <a href="tel:+918856864235">8856864235</a></p>
      <p><i class="bi bi-geo-alt-fill"></i> Location: Pune, India</p>
      <p><i class="bi bi-laptop-fill"></i> Profession: Web Developer & Python Developer</p>
      <p><i class="bi bi-linkedin"></i> LinkedIn: <a href="https://www.linkedin.com/in/atharv-trigune-833297230/" target="_blank">atharv-trigune</a></p>
      <p><i class="bi bi-github"></i> GitHub: <a href="https://github.com/AtharvTrigune" target="_blank">AtharvTrigune</a></p>
    </section>
    <footer>&copy; 2025 BrightBridge NGO | All Rights Reserved</footer>
  </body>
</html>
EOF

# Start Apache web server
sudo service httpd start
