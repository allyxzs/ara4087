# Command-line demo for ARA 4087 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4087"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4087.summary(lang)
puts Ara4087.privacy_note(lang)
puts
puts "== Ideas =="
Ara4087::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4087.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4087.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4087.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4087::Task.new("venue", true), Ara4087::Task.new("cake")]
guests = [Ara4087::Guest.new("Ana", 1, true), Ara4087::Guest.new("Bob", 1)]
moments = [Ara4087::Moment.new("19:00", "arrival"), Ara4087::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4087.tasks_done(tasks)}/#{tasks.size} (#{Ara4087.progress(Ara4087.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4087.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4087.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4087.budget_share(195.5, guests.size)}"
puts Ara4087.retrospective(moments, lang)
puts Ara4087.welcome("Allyson", lang)
