# Command-line demo for ARA 5782 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5782"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5782.summary(lang)
puts Ara5782.privacy_note(lang)
puts
puts "== Ideas =="
Ara5782::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5782.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5782.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5782.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5782::Task.new("venue", true), Ara5782::Task.new("cake")]
guests = [Ara5782::Guest.new("Ana", 1, true), Ara5782::Guest.new("Bob", 1)]
moments = [Ara5782::Moment.new("19:00", "arrival"), Ara5782::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5782.tasks_done(tasks)}/#{tasks.size} (#{Ara5782.progress(Ara5782.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5782.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5782.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5782.budget_share(195.5, guests.size)}"
puts Ara5782.retrospective(moments, lang)
puts Ara5782.welcome("Allyson", lang)
