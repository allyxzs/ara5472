# Command-line demo for ARA 5472 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5472"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5472.summary(lang)
puts Ara5472.privacy_note(lang)
puts
puts "== Ideas =="
Ara5472::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5472.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5472.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5472.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5472::Task.new("venue", true), Ara5472::Task.new("cake")]
guests = [Ara5472::Guest.new("Ana", 1, true), Ara5472::Guest.new("Bob", 1)]
moments = [Ara5472::Moment.new("19:00", "arrival"), Ara5472::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5472.tasks_done(tasks)}/#{tasks.size} (#{Ara5472.progress(Ara5472.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5472.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5472.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5472.budget_share(195.5, guests.size)}"
puts Ara5472.retrospective(moments, lang)
puts Ara5472.welcome("Allyson", lang)
