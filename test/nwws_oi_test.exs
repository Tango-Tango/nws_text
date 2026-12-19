defmodule NwsText.NwwsOiTest do
  use ExUnit.Case, async: true

  alias NwsText.Model.{CAP, TextProduct}
  alias NwsText.Model.CAP.{Area, Info}

  @cap_ns "urn:oasis:names:tc:emergency:cap:1.2"

  @cfwlox ~S"""


  406

  WHUS46 KLOX 190416

  CFWLOX



  Coastal Hazard Message

  National Weather Service Los Angeles/Oxnard CA

  816 PM PST Fri Dec 18 2026



  CAZ340-346-192315-

  /O.CAN.KLOX.SU.Y.0030.000000T0000Z-261219T0900Z/

  /O.EXT.KLOX.SU.W.0004.261219T0416Z-261220T0500Z/

  /O.CON.KLOX.CF.Y.0020.261219T0900Z-261219T1700Z/

  San Luis Obispo County Beaches-

  Santa Barbara County Central Coast Beaches-

  816 PM PST Fri Dec 18 2026



  ...HIGH SURF WARNING NOW IN EFFECT UNTIL 9 PM PST SATURDAY...

  ...COASTAL FLOOD ADVISORY REMAINS IN EFFECT FROM 1 AM TO 9 AM PST

  SATURDAY...



  * WHAT...For the High Surf Warning, dangerously large breaking 

    waves of 15 to 21 feet with dangerous rip currents. For the 

    Coastal Flood Advisory, minor coastal flooding expected.



  * WHERE...San Luis Obispo County Beaches and Santa Barbara 

    County Central Coast Beaches.



  * WHEN...For the High Surf Warning, until 9 PM PST Saturday. For 

    the Coastal Flood Advisory, from 1 AM to 9 AM PST Saturday.



  * IMPACTS...Moderate flooding of sea water is likely over some 

    vulnerable low-lying coastal areas, especially around the time 

    of high tide, including over beach parking lots, bike paths, 

    and harbor walkways. Moderate beach erosion is likely. 

    Isolated damage is unlikely but possible. Powerful waves and 

    strong rip currents will pose an exceptional risk of ocean 

    drowning and damage to coastal structures like piers and 

    jetties. Large breaking waves can cause injury, wash people 

    off beaches and rocks, and capsize small boats near shore.



  * ADDITIONAL DETAILS...High Surf and Coastal Flood Advisory 

    products will likely be needed each day well into next week. 

    There is a low to moderate chance for Coastal Flood Warnings 

    Monday and Tuesday.



  PRECAUTIONARY/PREPAREDNESS ACTIONS...



  Take the necessary actions to protect flood-prone property. Do

  NOT drive around barricades or through water of unknown depth.



  Everyone should remain out of the water due to life-threatening

  surf conditions. Stay off of jetties, piers, and other water side

  infrastructure.



  &&



  $$



  CAZ354-192315-

  /O.CON.KLOX.SU.Y.0030.000000T0000Z-261221T0200Z/

  /O.CON.KLOX.CF.Y.0019.261221T1200Z-261221T1700Z/

  Ventura County Beaches-

  816 PM PST Fri Dec 18 2026



  ...HIGH SURF ADVISORY REMAINS IN EFFECT UNTIL 6 PM PST SUNDAY...

  ...COASTAL FLOOD ADVISORY REMAINS IN EFFECT FROM 4 AM TO 9 AM PST

  MONDAY...



  * WHAT...For the High Surf Advisory, large breaking waves of 7 

    to 11 feet with dangerous rip currents. For the Coastal Flood 

    Advisory, minor coastal flooding expected.



  * WHERE...Ventura County Beaches.



  * WHEN...For the High Surf Advisory, until 6 PM PST Sunday. For 

    the Coastal Flood Advisory, from 4 AM to 9 AM PST Monday.



  * IMPACTS...Moderate flooding of sea water is likely over some 

    vulnerable low-lying coastal areas, especially around the time 

    of high tide, including over beach parking lots, bike paths, 

    and harbor walkways. Moderate beach erosion is likely. 

    Isolated damage is unlikely but possible. There is an 

    increased risk for ocean drowning. Rip currents can pull 

    swimmers and surfers out to sea. Large breaking waves can 

    cause injury, wash people off beaches and rocks, and capsize 

    small boats near shore.



  * ADDITIONAL DETAILS...Minor coastal flooding impacts are 

    possible around the morning high tides through the weekend. 

    Risk for high surf and coastal flooding will increase and 

    continue into next week.



  PRECAUTIONARY/PREPAREDNESS ACTIONS...



  Take the necessary actions to protect flood-prone property. Do

  NOT drive around barricades or through water of unknown depth.



  Remain out of the water due to dangerous surf conditions, or stay

  near occupied lifeguard towers. Rock jetties can be deadly in

  such conditions, stay off the rocks.



  &&



  $$



  CAZ362-366-192315-

  /O.CON.KLOX.CF.Y.0019.261221T1200Z-261221T1700Z/

  /O.CON.KLOX.BH.S.0032.000000T0000Z-261220T1700Z/

  Malibu Coast-Los Angeles County Beaches-

  816 PM PST Fri Dec 18 2026



  ...BEACH HAZARDS STATEMENT REMAINS IN EFFECT THROUGH SUNDAY

  MORNING...

  ...COASTAL FLOOD ADVISORY REMAINS IN EFFECT FROM 4 AM TO 9 AM PST

  MONDAY...



  * WHAT...For the Beach Hazards Statement, dangerous rip currents 

    and breaking waves due to elevated surf expected with local 

    sets of 7 to 8 feet. For the Coastal Flood Advisory, minor 

    coastal flooding expected.



  * WHERE...Malibu Coast and Los Angeles County Beaches.



  * WHEN...For the Beach Hazards Statement, through Sunday 

    morning. For the Coastal Flood Advisory, from 4 AM to 9 AM PST 

    Monday.



  * IMPACTS...Moderate flooding of sea water is likely over some 

    vulnerable low-lying coastal areas, especially around the time 

    of high tide, including over beach parking lots, bike paths, 

    and harbor walkways. Moderate beach erosion is likely. 

    Isolated damage is unlikely but possible. There is an 

    increased risk of ocean drowning. Rip currents can pull 

    swimmers and surfers out to sea. Waves can wash people off 

    beaches and rocks, and capsize small boats nearshore.



  * ADDITIONAL DETAILS...Minor coastal flooding impacts are 

    possible around the morning high tides through the weekend. An 

    upgrade to high surf advisory may be needed with future 

    updates. Risk for high surf and coastal flooding will increase 

    and continue into next week.



  PRECAUTIONARY/PREPAREDNESS ACTIONS...



  Take the necessary actions to protect flood-prone property. Do

  NOT drive around barricades or through water of unknown depth.



  Remain out of the water due to hazardous swimming conditions, or

  stay near occupied lifeguard towers. Rock jetties can be deadly

  in such conditions, stay off the rocks.



  &&



  $$


  """

  @caplox ~S"""


  408

  XOUS56 KWBC 190416

  CAPLOX

  <?xml version="1.0" encoding="UTF-8" standalone="yes"?>
  <alert xmlns="urn:oasis:names:tc:emergency:cap:1.2">
      <identifier>urn:oid:2.49.0.1.840.0.493a5c678b11771e18bd7005bfc44a91d1256683.003.1</identifier>
      <sender>w-nws.webmaster@noaa.gov</sender>
      <sent>2026-12-18T20:16:00-08:00</sent>
      <status>Actual</status>
      <msgType>Update</msgType>
      <source>211803 v2.3.0</source>
      <scope>Public</scope>
      <code>IPAWSv1.0</code>
      <references>w-nws.webmaster@noaa.gov,urn:oid:2.49.0.1.840.0.3c9b7bafcb7dcee4c79f0d1bf3f2df122daff230.003.1,2026-12-18T08:33:00-08:00 w-nws.webmaster@noaa.gov,urn:oid:2.49.0.1.840.0.59e64cad06a33d34237c35bc9fb98558aa1f4fb1.003.1,2026-12-18T14:16:00-08:00 w-nws.webmaster@noaa.gov,urn:oid:2.49.0.1.840.0.9dbdf6253872b91c94187d19efc2eda28e85d753.003.1,2026-12-18T19:51:00-08:00</references>
      <info>
          <language>en-US</language>
          <category>Met</category>
          <event>Coastal Flood Advisory</event>
          <responseType>Monitor</responseType>
          <urgency>Expected</urgency>
          <severity>Minor</severity>
          <certainty>Likely</certainty>
          <eventCode>
              <valueName>SAME</valueName>
              <value>NWS</value>
          </eventCode>
          <eventCode>
              <valueName>NationalWeatherService</valueName>
              <value>CFY</value>
          </eventCode>
          <effective>2026-12-18T20:16:00-08:00</effective>
          <onset>2026-12-21T04:00:00-08:00</onset>
          <expires>2026-12-19T15:15:00-08:00</expires>
          <senderName>NWS Los Angeles/Oxnard CA</senderName>
          <headline>Coastal Flood Advisory issued December 18 at 8:16PM PST until December 21 at 9:00AM PST by NWS Los Angeles/Oxnard CA</headline>
          <description>* WHAT...For the Beach Hazards Statement, dangerous rip currents
  and breaking waves due to elevated surf expected with local
  sets of 7 to 8 feet. For the Coastal Flood Advisory, minor
  coastal flooding expected.

  * WHERE...Malibu Coast and Los Angeles County Beaches.

  * WHEN...For the Beach Hazards Statement, through Sunday
  morning. For the Coastal Flood Advisory, from 4 AM to 9 AM PST
  Monday.

  * IMPACTS...Moderate flooding of sea water is likely over some
  vulnerable low-lying coastal areas, especially around the time
  of high tide, including over beach parking lots, bike paths,
  and harbor walkways. Moderate beach erosion is likely.
  Isolated damage is unlikely but possible. There is an
  increased risk of ocean drowning. Rip currents can pull
  swimmers and surfers out to sea. Waves can wash people off
  beaches and rocks, and capsize small boats nearshore.

  * ADDITIONAL DETAILS...Minor coastal flooding impacts are
  possible around the morning high tides through the weekend. An
  upgrade to high surf advisory may be needed with future
  updates. Risk for high surf and coastal flooding will increase
  and continue into next week.
  </description>
          <instruction>Take the necessary actions to protect flood-prone property. Do
  NOT drive around barricades or through water of unknown depth.

  Remain out of the water due to hazardous swimming conditions, or
  stay near occupied lifeguard towers. Rock jetties can be deadly
  in such conditions, stay off the rocks.</instruction>
          <web>http://www.weather.gov</web>
          <parameter>
              <valueName>AWIPSidentifier</valueName>
              <value>CFWLOX</value>
          </parameter>
          <parameter>
              <valueName>WMOidentifier</valueName>
              <value>WHUS46 KLOX 190416</value>
          </parameter>
          <parameter>
              <valueName>NWSheadline</valueName>
              <value>BEACH HAZARDS STATEMENT REMAINS IN EFFECT THROUGH SUNDAY MORNING... ...COASTAL FLOOD ADVISORY REMAINS IN EFFECT FROM 4 AM TO 9 AM PST MONDAY</value>
          </parameter>
          <parameter>
              <valueName>BLOCKCHANNEL</valueName>
              <value>EAS</value>
          </parameter>
          <parameter>
              <valueName>BLOCKCHANNEL</valueName>
              <value>NWEM</value>
          </parameter>
          <parameter>
              <valueName>VTEC</valueName>
              <value>/O.CON.KLOX.CF.Y.0019.261221T1200Z-261221T1700Z/</value>
          </parameter>
          <parameter>
              <valueName>eventEndingTime</valueName>
              <value>2026-12-21T09:00:00-08:00</value>
          </parameter>
          <parameter>
              <valueName>BLOCKCHANNEL</valueName>
              <value>CMAS</value>
          </parameter>
          <parameter>
              <valueName>expiredReferences</valueName>
              <value>w-nws.webmaster@noaa.gov,urn:oid:2.49.0.1.840.0.707270e99d7e53a4043d71097d8f1c24d10d9b5a.003.1,2026-12-17T18:03:00-08:00 w-nws.webmaster@noaa.gov,urn:oid:2.49.0.1.840.0.64d05b74efb810fadfaa93647e8719997c71455e.003.1,2026-12-18T00:53:00-08:00 w-nws.webmaster@noaa.gov,urn:oid:2.49.0.1.840.0.6e66b47fea9f0a58367e20a2664144be1cd002cb.003.1,2026-12-17T11:46:00-08:00</value>
          </parameter>
          <area>
              <areaDesc>Malibu Coast; Los Angeles County Beaches</areaDesc>
              <geocode>
                  <valueName>SAME</valueName>
                  <value>006037</value>
              </geocode>
              <geocode>
                  <valueName>UGC</valueName>
                  <value>CAZ362</value>
              </geocode>
              <geocode>
                  <valueName>UGC</valueName>
                  <value>CAZ366</value>
              </geocode>
          </area>
      </info>
  </alert>



  """

  @ffsmfl ~S"""


  520

  WGUS72 KMFL 190427

  FFSMFL



  Flash Flood Statement

  National Weather Service Miami FL

  1127 PM EST Fri Dec 18 2026



  FLC086-190437-

  /O.CAN.KMFL.FF.W.0026.000000T0000Z-261219T0530Z/

  /00000.0.ER.000000T0000Z.000000T0000Z.000000T0000Z.OO/

  Miami-Dade FL-

  1127 PM EST Fri Dec 18 2026



  ...FLASH FLOOD WARNING IS CANCELLED FOR MIAMI-DADE COUNTY...



  The heavy rain has ended. Flooding is no longer expected to pose a

  threat. Please continue to heed remaining road closures and avoid

  currently flooded roadways.



  &&



  LAT...LON 2576 8015 2581 8014 2581 8012 2576 8013



  $$



  WR


  """

  @capmfl ~S"""


  669

  XOUS52 KWBC 190427

  CAPMFL

  <?xml version="1.0" encoding="UTF-8" standalone="yes"?>
  <alert xmlns="urn:oasis:names:tc:emergency:cap:1.2">
      <identifier>urn:oid:2.49.0.1.840.0.135f9909d1caf7db33b1cf81fa8f743412688e8c.001.1</identifier>
      <sender>w-nws.webmaster@noaa.gov</sender>
      <sent>2026-12-18T23:27:00-05:00</sent>
      <status>Actual</status>
      <msgType>Cancel</msgType>
      <source>211803 v2.3.0</source>
      <scope>Public</scope>
      <code>IPAWSv1.0</code>
      <references>w-nws.webmaster@noaa.gov,urn:oid:2.49.0.1.840.0.297ba5ddd3ec00b04e7d3b8ca668ff3ff4ad9769.001.1,2026-12-18T22:30:00-05:00</references>
      <info>
          <language>en-US</language>
          <category>Met</category>
          <event>Flash Flood Warning</event>
          <responseType>AllClear</responseType>
          <urgency>Past</urgency>
          <severity>Minor</severity>
          <certainty>Observed</certainty>
          <eventCode>
              <valueName>SAME</valueName>
              <value>FFS</value>
          </eventCode>
          <eventCode>
              <valueName>NationalWeatherService</valueName>
              <value>FFW</value>
          </eventCode>
          <effective>2026-12-18T23:27:00-05:00</effective>
          <onset>2026-12-18T23:27:00-05:00</onset>
          <expires>2026-12-18T23:42:58-05:00</expires>
          <senderName>NWS Miami FL</senderName>
          <headline>The Flash Flood Warning has been cancelled.</headline>
          <description>The Flash Flood Warning has been cancelled and is no longer in effect.</description>
          <web>http://www.weather.gov</web>
          <parameter>
              <valueName>AWIPSidentifier</valueName>
              <value>FFSMFL</value>
          </parameter>
          <parameter>
              <valueName>WMOidentifier</valueName>
              <value>WGUS72 KMFL 190427</value>
          </parameter>
          <parameter>
              <valueName>NWSheadline</valueName>
              <value>FLASH FLOOD WARNING IS CANCELLED FOR MIAMI-DADE COUNTY</value>
          </parameter>
          <parameter>
              <valueName>BLOCKCHANNEL</valueName>
              <value>EAS</value>
          </parameter>
          <parameter>
              <valueName>BLOCKCHANNEL</valueName>
              <value>NWEM</value>
          </parameter>
          <parameter>
              <valueName>EAS-ORG</valueName>
              <value>WXR</value>
          </parameter>
          <parameter>
              <valueName>VTEC</valueName>
              <value>/O.CAN.KMFL.FF.W.0026.000000T0000Z-261219T0530Z/</value>
          </parameter>
          <parameter>
              <valueName>eventEndingTime</valueName>
              <value>2026-12-19T00:30:00-05:00</value>
          </parameter>
          <parameter>
              <valueName>BLOCKCHANNEL</valueName>
              <value>CMAS</value>
          </parameter>
          <area>
              <areaDesc>Miami-Dade, FL</areaDesc>
              <polygon>25.76,-80.15 25.81,-80.14 25.81,-80.12 25.76,-80.13 25.76,-80.15</polygon>
              <geocode>
                  <valueName>SAME</valueName>
                  <value>012086</value>
              </geocode>
              <geocode>
                  <valueName>UGC</valueName>
                  <value>FLC086</value>
              </geocode>
          </area>
      </info>
  </alert>



  """

  @capwbc ~S"""


  479

  XOUS55 KWBC 190423

  CAPWBC

  <?xml version="1.0" encoding="UTF-8" standalone="yes"?>
  <alert xmlns="urn:oasis:names:tc:emergency:cap:1.2">
      <identifier>urn:oid:2.49.0.1.840.0-KEEPALIVE-14985</identifier>
      <sender>w-nws.webmaster@noaa.gov</sender>
      <sent>2026-12-19T04:23:32-00:00</sent>
      <status>Test</status>
      <msgType>Alert</msgType>
      <source>211803 v2.3.0</source>
      <scope>Public</scope>
      <code>IPAWSv1.0</code>
      <note>This is only a test for monitoring of vital dissemination systems.</note>
      <info>
          <language>en-US</language>
          <category>Met</category>
          <event>Test Message</event>
          <responseType>None</responseType>
          <urgency>Unknown</urgency>
          <severity>Unknown</severity>
          <certainty>Unknown</certainty>
          <eventCode>
              <valueName>SAME</valueName>
              <value>NWS</value>
          </eventCode>
          <eventCode>
              <valueName>NationalWeatherService</valueName>
              <value>TST</value>
          </eventCode>
          <effective>2026-12-19T04:23:32-00:00</effective>
          <expires>2026-12-19T04:33:32-00:00</expires>
          <senderName>NWS</senderName>
          <description>Monitoring message only. Please disregard.</description>
          <instruction>Monitoring message only. Please disregard.</instruction>
          <web>http://www.weather.gov</web>
          <parameter>
              <valueName>AWIPSidentifier</valueName>
              <value>KEPWBC</value>
          </parameter>
          <parameter>
              <valueName>WMOidentifier</valueName>
              <value>NZUS91 KWBC 190423</value>
          </parameter>
          <parameter>
              <valueName>BLOCKCHANNEL</valueName>
              <value>CMAS</value>
          </parameter>
          <parameter>
              <valueName>BLOCKCHANNEL</valueName>
              <value>EAS</value>
          </parameter>
          <parameter>
              <valueName>BLOCKCHANNEL</valueName>
              <value>NWEM</value>
          </parameter>
          <area>
              <areaDesc>Montgomery</areaDesc>
              <geocode>
                  <valueName>SAME</valueName>
                  <value>024031</value>
              </geocode>
              <geocode>
                  <valueName>UGC</valueName>
                  <value>MDC031</value>
              </geocode>
          </area>
      </info>
  </alert>



  """

  defp parse!(raw, reference_time) do
    assert {:ok, %TextProduct{} = product} = NwsText.parse(raw, reference_time: reference_time)
    product
  end

  defp single_newline(raw), do: String.replace(raw, "\n\n", "\n")
  defp noaaport(raw), do: String.replace(raw, "\n", "\r\r\n")

  # Joins lines the way XML normalization of `\r\r\n` does.
  defp double_spaced(lines), do: Enum.join(lines, "\n\n") <> "\n\n"

  defp ugcs(segment), do: Enum.map(segment.ugc_codes, & &1.raw_code)

  defp vtecs(segment),
    do: Enum.map(segment.vtec_codes, &{&1.action, &1.phenomenon <> "." <> &1.significance, &1.event_tracking_number})

  defp coded(product), do: Enum.filter(product.segments, &(&1.ugc_codes != []))

  defp parameters(info, name), do: for(%{name: ^name, value: value} <- info.parameters, do: value)

  defp cap_xml(opts \\ []) do
    prefix = Keyword.get(opts, :prefix)
    tag = fn name -> if prefix, do: "#{prefix}:#{name}", else: name end
    ns = if prefix, do: "xmlns:#{prefix}", else: "xmlns"
    info_extra = Keyword.get(opts, :info, "")
    area_extra = Keyword.get(opts, :area, "")

    """
    <?xml version="1.0" encoding="UTF-8" standalone="yes"?>
    <#{tag.("alert")} #{ns}="#{@cap_ns}">
      <#{tag.("identifier")}>id-1</#{tag.("identifier")}>
      <#{tag.("sender")}>sender@example.test</#{tag.("sender")}>
      <#{tag.("sent")}>2026-12-19T04:23:32-00:00</#{tag.("sent")}>
      <#{tag.("status")}>Actual</#{tag.("status")}>
      <#{tag.("msgType")}>Alert</#{tag.("msgType")}>
      <#{tag.("source")}>src</#{tag.("source")}>
      <#{tag.("scope")}>Public</#{tag.("scope")}>
      <#{tag.("code")}>A</#{tag.("code")}>
      <#{tag.("code")}>B</#{tag.("code")}>
      <#{tag.("note")}>a note</#{tag.("note")}>
      <#{tag.("info")}>
        <#{tag.("event")}>Test Event</#{tag.("event")}>
        <#{tag.("headline")}>A headline</#{tag.("headline")}>
        #{info_extra}
        <#{tag.("parameter")}>
          <#{tag.("valueName")}>K</#{tag.("valueName")}>
          <#{tag.("value")}>V1</#{tag.("value")}>
        </#{tag.("parameter")}>
        <#{tag.("area")}>
          <#{tag.("areaDesc")}>Somewhere</#{tag.("areaDesc")}>
          #{area_extra}
        </#{tag.("area")}>
      </#{tag.("info")}>
    </#{tag.("alert")}>
    """
  end

  defp cap_product(xml), do: "\n\n408\n\nXOUS56 KWBC 190416\n\nCAPLOX\n\n" <> xml

  defp parse_cap(xml), do: parse!(cap_product(xml), ~U[2026-12-19 04:16:00Z])

  defp polygon_xml(text), do: "<polygon>#{text}</polygon>"

  defp only_area(%TextProduct{cap: %CAP{infos: [%Info{areas: [%Area{} = area]}]}}), do: area

  describe "CFWLOX (live text product, XML-normalized \\n\\n)" do
    setup do
      {:ok, raw: @cfwlox, product: parse!(@cfwlox, ~U[2026-12-19 04:16:00Z])}
    end

    test "parses the WMO header and keeps raw text", %{raw: raw, product: product} do
      assert product.wmo_id == "WHUS46"
      assert product.issuing_center == "KLOX"
      assert product.awips_id == "CFWLOX"
      assert product.diagnostics == []
      assert product.cap == nil
      assert product.raw_text == raw
    end

    test "parses three coded segments with UGCs", %{product: product} do
      assert length(coded(product)) == 3
      assert Enum.map(coded(product), &ugcs/1) == [["CAZ340", "CAZ346"], ["CAZ354"], ["CAZ362", "CAZ366"]]
    end

    test "parses seven VTEC codes across the segments", %{product: product} do
      assert Enum.map(coded(product), &vtecs/1) == [
               [{"CAN", "SU.Y", 30}, {"EXT", "SU.W", 4}, {"CON", "CF.Y", 20}],
               [{"CON", "SU.Y", 30}, {"CON", "CF.Y", 19}],
               [{"CON", "CF.Y", 19}, {"CON", "BH.S", 32}]
             ]

      assert product |> coded() |> Enum.flat_map(& &1.vtec_codes) |> length() == 7
    end

    test "keeps multi-line headlines per segment", %{product: product} do
      assert Enum.map(coded(product), & &1.headlines) == [
               [
                 "HIGH SURF WARNING NOW IN EFFECT UNTIL 9 PM PST SATURDAY",
                 "COASTAL FLOOD ADVISORY REMAINS IN EFFECT FROM 1 AM TO 9 AM PST SATURDAY"
               ],
               [
                 "HIGH SURF ADVISORY REMAINS IN EFFECT UNTIL 6 PM PST SUNDAY",
                 "COASTAL FLOOD ADVISORY REMAINS IN EFFECT FROM 4 AM TO 9 AM PST MONDAY"
               ],
               [
                 "BEACH HAZARDS STATEMENT REMAINS IN EFFECT THROUGH SUNDAY MORNING",
                 "COASTAL FLOOD ADVISORY REMAINS IN EFFECT FROM 4 AM TO 9 AM PST MONDAY"
               ]
             ]
    end

    test "parse_narrative/1 on segments preserves multi-line sections", %{product: product} do
      for segment <- coded(product) do
        assert {:ok, narrative} = NwsText.parse_narrative(segment.raw_text)
        assert narrative.headlines == segment.headlines

        assert Enum.map(narrative.sections, & &1.label) == [
                 "WHAT",
                 "WHERE",
                 "WHEN",
                 "IMPACT",
                 "ADDITIONAL DETAILS",
                 "PRECAUTIONARY/PREPAREDNESS ACTIONS"
               ]

        for %{text: text} <- narrative.sections, do: refute(text == "")
      end

      assert {:ok, narrative} = NwsText.parse_narrative(hd(product.segments).raw_text)
      sections = Map.new(narrative.sections, &{&1.label, &1.text})

      assert sections["WHAT"] =~ "dangerously large breaking"
      assert sections["WHAT"] =~ "Coastal Flood Advisory, minor coastal flooding expected."
      assert sections["WHERE"] =~ "San Luis Obispo County Beaches and Santa Barbara"
      assert sections["WHERE"] =~ "County Central Coast Beaches."
      assert sections["WHEN"] =~ "For the High Surf Warning, until 9 PM PST Saturday."
      assert sections["WHEN"] =~ "the Coastal Flood Advisory, from 1 AM to 9 AM PST Saturday."
      assert sections["IMPACT"] =~ "Moderate flooding of sea water"
      assert sections["IMPACT"] =~ "off beaches and rocks, and capsize small boats near shore."
      assert sections["ADDITIONAL DETAILS"] =~ "There is a low to moderate chance"
      assert sections["PRECAUTIONARY/PREPAREDNESS ACTIONS"] =~ "Take the necessary actions"
      assert sections["PRECAUTIONARY/PREPAREDNESS ACTIONS"] =~ "infrastructure."
    end

    test "parse_narrative/1 accepts the double-spaced text directly", %{raw: raw, product: product} do
      assert {:ok, narrative} = NwsText.parse_narrative(raw)

      assert Enum.take(narrative.headlines, 2) == hd(product.segments).headlines
      assert length(narrative.headlines) == 6
      assert Enum.count(narrative.sections, &(&1.label == "WHAT")) == 3
      assert Enum.count(narrative.sections, &(&1.label == "IMPACT")) == 3
      assert Enum.count(narrative.sections, &(&1.label == "PRECAUTIONARY/PREPAREDNESS ACTIONS")) == 3

      what = Enum.find(narrative.sections, &(&1.label == "WHAT"))
      assert what.text =~ "dangerously large breaking"
      assert what.text =~ "minor coastal flooding expected."
    end

    test "parses identically for \\n\\n, \\r\\r\\n, and single-\\n text", %{raw: raw, product: product} do
      reference_time = ~U[2026-12-19 04:16:00Z]

      for variant <- [raw |> single_newline() |> noaaport(), single_newline(raw)] do
        other = parse!(variant, reference_time)

        assert other.raw_text == variant
        assert other.diagnostics == []
        assert {other.wmo_id, other.issuing_center, other.awips_id} == {"WHUS46", "KLOX", "CFWLOX"}
        assert other.wmo_issued_at == product.wmo_issued_at
        assert length(other.segments) == length(product.segments)

        for {a, b} <- Enum.zip(coded(product), coded(other)) do
          assert ugcs(a) == ugcs(b)
          assert a.vtec_codes == b.vtec_codes
          assert a.headlines == b.headlines
          assert a.ugc_expires_at == b.ugc_expires_at
        end
      end
    end
  end

  describe "CAPLOX (live CAP 1.2 zone alert)" do
    setup do
      product = parse!(@caplox, ~U[2026-12-19 04:16:00Z])
      assert %CAP{infos: [%Info{areas: [%Area{}]}]} = product.cap
      {:ok, raw: @caplox, product: product, cap: product.cap, info: hd(product.cap.infos)}
    end

    test "parses the WMO wrapper", %{raw: raw, product: product} do
      assert product.wmo_id == "XOUS56"
      assert product.issuing_center == "KWBC"
      assert product.awips_id == "CAPLOX"
      assert product.diagnostics == []
      assert product.raw_text == raw
    end

    test "extracts the CAP envelope", %{cap: cap} do
      assert cap.identifier == "urn:oid:2.49.0.1.840.0.493a5c678b11771e18bd7005bfc44a91d1256683.003.1"
      assert cap.sender == "w-nws.webmaster@noaa.gov"
      assert cap.sent_at == ~U[2026-12-19 04:16:00Z]
      assert cap.status == "Actual"
      assert cap.message_type == "Update"
      assert cap.source == "211803 v2.3.0"
      assert cap.scope == "Public"
      assert cap.note == nil
      assert cap.codes == ["IPAWSv1.0"]
      assert length(cap.references) == 3
    end

    test "extracts info fields", %{info: info} do
      assert info.language == "en-US"
      assert info.category == "Met"
      assert info.event == "Coastal Flood Advisory"
      assert info.response_type == "Monitor"
      assert info.urgency == "Expected"
      assert info.severity == "Minor"
      assert info.certainty == "Likely"
      assert info.effective_at == ~U[2026-12-19 04:16:00Z]
      assert info.onset_at == ~U[2026-12-21 12:00:00Z]
      assert info.expires_at == ~U[2026-12-19 23:15:00Z]
      assert info.sender_name == "NWS Los Angeles/Oxnard CA"
      assert info.headline =~ "Coastal Flood Advisory issued December 18 at 8:16PM PST"
      assert info.description =~ "* WHAT...For the Beach Hazards Statement"
      assert info.description =~ "and continue into next week."
      assert info.instruction =~ "Take the necessary actions to protect flood-prone property."
      assert info.instruction =~ "stay off the rocks."
      assert info.web == "http://www.weather.gov"

      assert info.event_codes == [
               %{name: "SAME", value: "NWS"},
               %{name: "NationalWeatherService", value: "CFY"}
             ]
    end

    test "preserves parameters in document order with repeated keys", %{info: info} do
      assert Enum.map(info.parameters, & &1.name) ==
               ~w(AWIPSidentifier WMOidentifier NWSheadline BLOCKCHANNEL BLOCKCHANNEL VTEC eventEndingTime BLOCKCHANNEL expiredReferences)

      assert parameters(info, "BLOCKCHANNEL") == ["EAS", "NWEM", "CMAS"]
      assert parameters(info, "VTEC") == ["/O.CON.KLOX.CF.Y.0019.261221T1200Z-261221T1700Z/"]
      assert parameters(info, "AWIPSidentifier") == ["CFWLOX"]
      assert parameters(info, "WMOidentifier") == ["WHUS46 KLOX 190416"]
      assert [<<"BEACH HAZARDS STATEMENT", _::binary>>] = parameters(info, "NWSheadline")
      assert parameters(info, "eventEndingTime") == ["2026-12-21T09:00:00-08:00"]
      assert [<<"w-nws.webmaster@noaa.gov,", _::binary>>] = parameters(info, "expiredReferences")
    end

    test "extracts area description, geocodes, and no polygons", %{info: info} do
      assert [area] = info.areas
      assert area.description == "Malibu Coast; Los Angeles County Beaches"
      assert %{name: "SAME", value: "006037"} in area.geocodes
      assert %{name: "UGC", value: "CAZ362"} in area.geocodes
      assert %{name: "UGC", value: "CAZ366"} in area.geocodes
      assert area.polygons == []
    end

    test "parses identically for \\r\\r\\n wrapper text", %{raw: raw, product: product} do
      [wrapper, xml] = String.split(raw, "<?xml", parts: 2)
      variant = (wrapper |> single_newline() |> noaaport()) <> "<?xml" <> xml
      other = parse!(variant, ~U[2026-12-19 04:16:00Z])
      assert other.cap == product.cap
      assert other.awips_id == "CAPLOX"
      assert other.diagnostics == []
    end
  end

  describe "FFSMFL (live flash flood statement)" do
    setup do
      {:ok, raw: @ffsmfl, product: parse!(@ffsmfl, ~U[2026-12-19 04:27:00Z])}
    end

    test "parses the header and keeps raw text", %{raw: raw, product: product} do
      assert product.wmo_id == "WGUS72"
      assert product.issuing_center == "KMFL"
      assert product.awips_id == "FFSMFL"
      assert product.diagnostics == []
      assert product.raw_text == raw
    end

    test "parses the coded segment", %{product: product} do
      assert [first, _signature] = product.segments
      assert ugcs(first) == ["FLC086"]

      assert [%{action: "CAN", office: "KMFL", phenomenon: "FF", significance: "W", event_tracking_number: 26}] =
               first.vtec_codes

      assert [%{raw_line: "/00000.0.ER.000000T0000Z.000000T0000Z.000000T0000Z.OO/"}] = first.hydrologic_vtec
      assert length(first.hydrologic_vtec) == 1
      assert first.headlines == ["FLASH FLOOD WARNING IS CANCELLED FOR MIAMI-DADE COUNTY"]

      assert %Geo.Polygon{srid: 4326, coordinates: [ring]} = first.polygon
      assert length(ring) == 5
      assert hd(ring) == List.last(ring)
      assert ring == [{-80.15, 25.76}, {-80.14, 25.81}, {-80.12, 25.81}, {-80.13, 25.76}, {-80.15, 25.76}]
    end

    test "keeps the trailing signature after the final $$ as an uncoded segment", %{product: product} do
      assert [_, signature] = product.segments
      assert signature.index == 1
      assert signature.ugc_codes == []
      assert signature.vtec_codes == []
      assert String.trim(signature.raw_text) == "WR"
    end
  end

  describe "CAPMFL (live CAP cancel with polygon)" do
    setup do
      product = parse!(@capmfl, ~U[2026-12-19 04:27:00Z])
      {:ok, product: product, cap: product.cap, info: hd(product.cap.infos)}
    end

    test "parses the header", %{product: product} do
      assert product.wmo_id == "XOUS52"
      assert product.issuing_center == "KWBC"
      assert product.awips_id == "CAPMFL"
      assert product.diagnostics == []
      assert product.raw_text == @capmfl
    end

    test "extracts envelope and info", %{cap: cap, info: info} do
      assert cap.status == "Actual"
      assert cap.message_type == "Cancel"
      assert cap.sent_at == ~U[2026-12-19 04:27:00Z]
      assert length(cap.references) == 1
      assert info.event == "Flash Flood Warning"
      assert info.response_type == "AllClear"
      assert info.urgency == "Past"
      assert info.severity == "Minor"
      assert info.certainty == "Observed"
      assert parameters(info, "BLOCKCHANNEL") == ["EAS", "NWEM", "CMAS"]
      assert parameters(info, "EAS-ORG") == ["WXR"]
    end

    test "converts the lat,lon polygon to {lon, lat} and extracts geocodes", %{info: info} do
      assert [area] = info.areas
      assert area.description == "Miami-Dade, FL"

      assert area.polygons == [
               %Geo.Polygon{
                 srid: 4326,
                 coordinates: [[{-80.15, 25.76}, {-80.14, 25.81}, {-80.12, 25.81}, {-80.13, 25.76}, {-80.15, 25.76}]]
               }
             ]

      assert %{name: "SAME", value: "012086"} in area.geocodes
      assert %{name: "UGC", value: "FLC086"} in area.geocodes
    end
  end

  describe "CAPWBC (live keepalive with -00:00 timestamps)" do
    setup do
      product = parse!(@capwbc, ~U[2026-12-19 04:23:00Z])
      {:ok, product: product, cap: product.cap, info: hd(product.cap.infos)}
    end

    test "parses the header without diagnostics", %{product: product} do
      assert product.wmo_id == "XOUS55"
      assert product.issuing_center == "KWBC"
      assert product.awips_id == "CAPWBC"
      assert product.diagnostics == []
      assert product.raw_text == @capwbc
    end

    test "accepts RFC 3339 -00:00 offsets", %{cap: cap, info: info} do
      assert cap.identifier == "urn:oid:2.49.0.1.840.0-KEEPALIVE-14985"
      assert cap.status == "Test"
      assert cap.message_type == "Alert"
      assert cap.note == "This is only a test for monitoring of vital dissemination systems."
      assert cap.sent_at == ~U[2026-12-19 04:23:32Z]
      assert info.effective_at == ~U[2026-12-19 04:23:32Z]
      assert info.expires_at == ~U[2026-12-19 04:33:32Z]
      assert info.onset_at == nil
      assert info.headline == nil
      assert parameters(info, "BLOCKCHANNEL") == ["CMAS", "EAS", "NWEM"]
    end
  end

  describe "double-spaced edge cases" do
    @header ["WFUS53 KHUN 052010", "TORHUN"]

    test "multi-line LAT...LON polygon with \\n\\n between continuation lines" do
      raw =
        double_spaced(
          @header ++
            [
              "",
              "ALC089-052130-",
              "/O.NEW.KHUN.TO.W.0001.261005T2010Z-261005T2100Z/",
              "Madison AL-",
              "LAT...LON 3450 08630 3460 08640",
              "3470 08640 3450 08630",
              "$$"
            ]
        )

      product = parse!(raw, ~U[2026-10-05 20:15:00Z])
      assert product.diagnostics == []
      assert product.raw_text == raw
      assert [segment | _] = product.segments

      assert segment.polygon == %Geo.Polygon{
               srid: 4326,
               coordinates: [[{-86.3, 34.5}, {-86.4, 34.6}, {-86.4, 34.7}, {-86.3, 34.5}]]
             }
    end

    test "multi-line UGC block with \\n\\n between continuation lines" do
      raw =
        double_spaced(
          @header ++
            [
              "",
              "ALC089-091-",
              "ALC093>094-052130-",
              "/O.NEW.KHUN.TO.W.0001.261005T2010Z-261005T2100Z/",
              "Madison AL-",
              "$$"
            ]
        )

      product = parse!(raw, ~U[2026-10-05 20:15:00Z])
      assert product.diagnostics == []
      assert [segment | _] = product.segments
      assert ugcs(segment) == ~w(ALC089 ALC091 ALC093 ALC094)
      assert segment.ugc_expires_at == ~U[2026-10-05 21:30:00Z]
      assert [%{action: "NEW", phenomenon: "TO"}] = segment.vtec_codes
    end

    test "multi-line headline and WHAT section with \\n\\n and \\n\\n\\n\\n breaks" do
      text =
        double_spaced([
          "...SEVERE WEATHER IS EXPECTED",
          "TO CONTINUE ACROSS THE AREA...",
          "",
          "* WHAT...Large hail and damaging",
          "  winds are possible.",
          "",
          "* WHERE...Madison County."
        ])

      assert {:ok, narrative} = NwsText.parse_narrative(text)
      assert narrative.headlines == ["SEVERE WEATHER IS EXPECTED TO CONTINUE ACROSS THE AREA"]

      assert narrative.sections == [
               %{label: "WHAT", text: "Large hail and damaging\nwinds are possible."},
               %{label: "WHERE", text: "Madison County."}
             ]
    end

    test "raw text is unchanged for double-spaced products" do
      raw = double_spaced(@header ++ ["", "ALC089-052130-", "$$"])
      assert parse!(raw, ~U[2026-10-05 20:15:00Z]).raw_text == raw
    end
  end

  describe "single-newline text is not collapsed" do
    test "parse_narrative/1 keeps legitimate paragraph breaks" do
      text = "...HEADLINE ONE...\n\n* WHAT...First line\n  second line\n\n* WHERE...Somewhere\n\nMore detail here.\n"

      assert {:ok, narrative} = NwsText.parse_narrative(text)
      assert narrative.headlines == ["HEADLINE ONE"]

      assert narrative.sections == [
               %{label: "WHAT", text: "First line\nsecond line"},
               # The blank line still ends the section, so it was not collapsed.
               %{label: "WHERE", text: "Somewhere"}
             ]
    end

    test "parse/2 keeps paragraph breaks within a segment" do
      raw =
        "WFUS53 KHUN 052010\nTORHUN\nALC089-052130-\n/O.NEW.KHUN.TO.W.0001.261005T2010Z-261005T2100Z/\n\n" <>
          "...TORNADO WARNING...\n\n* WHAT...Tornado.\n\n* WHERE...Madison.\n$$\n"

      product = parse!(raw, ~U[2026-10-05 20:15:00Z])
      assert [segment] = product.segments
      assert segment.raw_text =~ "\n\n* WHAT...Tornado.\n\n* WHERE...Madison."
      assert segment.headlines == ["TORNADO WARNING"]
      assert product.raw_text == raw
    end
  end

  describe "CAP polygons" do
    test "closes open polygons with three or four distinct points" do
      three = polygon_xml("25.0,-80.0 25.5,-80.5 26.0,-80.0")
      four = polygon_xml("25.0,-80.0 25.5,-80.5 26.0,-80.0 26.0,-79.0")
      product = parse_cap(cap_xml(area: three <> four))

      assert product.diagnostics == []

      assert only_area(product).polygons == [
               %Geo.Polygon{srid: 4326, coordinates: [[{-80.0, 25.0}, {-80.5, 25.5}, {-80.0, 26.0}, {-80.0, 25.0}]]},
               %Geo.Polygon{
                 srid: 4326,
                 coordinates: [[{-80.0, 25.0}, {-80.5, 25.5}, {-80.0, 26.0}, {-79.0, 26.0}, {-80.0, 25.0}]]
               }
             ]
    end

    for {name, text} <- [
          {"bad syntax", "25.0;-80.0 25.5,-80.5 26.0,-80.0"},
          {"non-numeric", "north,west 25.5,-80.5 26.0,-80.0"},
          {"latitude out of range", "91.0,-80.0 25.5,-80.5 26.0,-80.0"},
          {"longitude out of range", "25.0,-181.0 25.5,-80.5 26.0,-80.0"},
          {"too few distinct points", "25.0,-80.0 25.5,-80.5 25.0,-80.0"},
          {"empty", ""}
        ] do
      test "malformed polygon (#{name}) emits a diagnostic and no geometry" do
        product = parse_cap(cap_xml(area: polygon_xml(unquote(text))))

        assert [%NwsText.Diagnostic{code: :invalid_cap_polygon}] = product.diagnostics
        assert only_area(product).polygons == []
        assert product.cap.identifier == "id-1"
        assert only_area(product).description == "Somewhere"
      end
    end

    test "returns only the valid polygon when another in the same area is malformed" do
      xml = polygon_xml("25.0,-80.0 95.5,-80.5 26.0,-80.0") <> polygon_xml("25.0,-80.0 25.5,-80.5 26.0,-80.0")
      product = parse_cap(cap_xml(area: xml))

      assert [%NwsText.Diagnostic{code: :invalid_cap_polygon}] = product.diagnostics

      assert only_area(product).polygons == [
               %Geo.Polygon{srid: 4326, coordinates: [[{-80.0, 25.0}, {-80.5, 25.5}, {-80.0, 26.0}, {-80.0, 25.0}]]}
             ]
    end
  end

  describe "invalid optional CAP timestamps" do
    for {tag, field} <- [{"effective", :effective_at}, {"onset", :onset_at}, {"expires", :expires_at}] do
      test "invalid <#{tag}> emits a diagnostic, nils the field, and keeps the envelope" do
        valid = "2026-12-19T04:23:32-00:00"

        info =
          Enum.map_join(~w(effective onset expires), "\n", fn tag ->
            value = if tag == unquote(tag), do: "not-a-time", else: valid
            "<#{tag}>#{value}</#{tag}>"
          end)

        product = parse_cap(cap_xml(info: info))

        assert [%NwsText.Diagnostic{code: :invalid_cap_timestamp}] = product.diagnostics
        assert %CAP{identifier: "id-1", sent_at: ~U[2026-12-19 04:23:32Z], infos: [cap_info]} = product.cap
        assert Map.fetch!(cap_info, unquote(field)) == nil

        for other <- [:effective_at, :onset_at, :expires_at] -- [unquote(field)] do
          assert Map.fetch!(cap_info, other) == ~U[2026-12-19 04:23:32Z]
        end

        assert cap_info.event == "Test Event"
        assert cap_info.parameters == [%{name: "K", value: "V1"}]
      end
    end

    test "accepts both -00:00 and +00:00 UTC offsets" do
      info = "<effective>2026-12-19T04:23:32+00:00</effective><onset>2026-12-19T04:23:32Z</onset>"
      product = parse_cap(cap_xml(info: info))
      assert product.diagnostics == []
      assert [%Info{effective_at: ~U[2026-12-19 04:23:32Z], onset_at: ~U[2026-12-19 04:23:32Z]}] = product.cap.infos
    end
  end

  describe "CAP namespace-URI matching" do
    for prefix <- [nil, "cap", "x"] do
      test "extracts CAP 1.2 fields with prefix #{inspect(prefix)}" do
        area = polygon_xml("25.0,-80.0 25.5,-80.5 26.0,-80.0")
        area = if unquote(prefix), do: String.replace(area, "polygon", "#{unquote(prefix)}:polygon"), else: area
        product = parse_cap(cap_xml(prefix: unquote(prefix), area: area))

        assert product.diagnostics == []
        assert %CAP{source: "src", scope: "Public", note: "a note", codes: ["A", "B"]} = product.cap
        assert [%Info{headline: "A headline", parameters: [%{name: "K", value: "V1"}]}] = product.cap.infos
        assert [%Geo.Polygon{srid: 4326}] = only_area(product).polygons
      end
    end

    test "ignores elements from a different namespace" do
      xml =
        String.replace(
          cap_xml(),
          ~s(<alert xmlns="#{@cap_ns}">),
          ~s(<alert xmlns="#{@cap_ns}" xmlns:o="urn:other">)
        )
        |> String.replace("<source>src</source>", "<o:source>src</o:source>")
        |> String.replace("<scope>Public</scope>", "<o:scope>Public</o:scope>")

      product = parse_cap(xml)
      assert %CAP{source: nil, scope: nil, note: "a note", codes: ["A", "B"]} = product.cap
    end
  end

  describe "regression: verbatim Segment.raw_text" do
    test "preserves \\r\\n bytes" do
      raw = "WHUS46 KLOX 190416\r\nCFWLOX\r\nBody"
      assert [segment] = parse!(raw, ~U[2026-12-19 04:16:00Z]).segments
      assert segment.raw_text == raw
    end

    test "is an exact substring of raw for \\r\\r\\n and \\n\\n CFWLOX" do
      for raw <- [@cfwlox |> single_newline() |> noaaport(), @cfwlox] do
        product = parse!(raw, ~U[2026-12-19 04:16:00Z])
        assert product.segments != []

        for segment <- product.segments do
          assert String.contains?(raw, segment.raw_text)
        end
      end
    end
  end

  describe "regression: source-mapped line numbers" do
    test "ParseError.line is the original source line" do
      raw = "WHUS46 KLOX 190416\n\nCFWLOX\n\nALZ123-x"

      assert {:error, %NwsText.ParseError{code: :invalid_ugc, line: 5}} =
               NwsText.parse(raw, reference_time: ~U[2026-12-19 04:16:00Z])
    end

    test "invalid polygon after && reports the source line" do
      raw = String.replace(@ffsmfl, "LAT...LON 2576 8015", "LAT...LON 9999 8015")
      product = parse!(raw, ~U[2026-12-19 04:27:00Z])
      assert [%NwsText.Diagnostic{code: :invalid_polygon, line: line}] = product.diagnostics
      assert line == line_of(raw, "LAT...LON")
    end

    test "invalid polygon in a second segment reports the source line" do
      raw =
        String.replace(@ffsmfl, "WR", "FLC087-190437-\n\nMiami-Dade FL-\n\nText.\n\nLAT...LON 9999 8015\n\n$$\n\nWR")

      product = parse!(raw, ~U[2026-12-19 04:27:00Z])
      assert [%NwsText.Diagnostic{code: :invalid_polygon, line: line}] = product.diagnostics
      assert line == line_of(raw, "LAT...LON 9999")
    end

    test "invalid CAP effective timestamp reports the <alert source line" do
      raw = String.replace(@capmfl, ~r{<effective>[^<]*</effective>}, "<effective>bogus</effective>")
      product = parse!(raw, ~U[2026-12-19 04:27:00Z])

      assert [%NwsText.Diagnostic{code: :invalid_cap_timestamp, line: line, message: "invalid CAP effective timestamp"}] =
               product.diagnostics

      assert line == line_of(raw, "<alert")
    end
  end

  describe "regression: header-anchored spacing detection" do
    test "a stray single \\n inside double-spaced FFSMFL still parses cleanly" do
      raw = String.replace(@ffsmfl, "Miami-Dade FL-\n\n  1127 PM", "Miami-Dade FL-\n1127 PM")

      raw =
        if raw == @ffsmfl,
          do: String.replace(@ffsmfl, "Miami-Dade FL-\n\n1127 PM", "Miami-Dade FL-\n1127 PM"),
          else: raw

      refute raw == @ffsmfl
      product = parse!(raw, ~U[2026-12-19 04:27:00Z])

      assert product.diagnostics == []
      assert {product.wmo_id, product.issuing_center, product.awips_id} == {"WGUS72", "KMFL", "FFSMFL"}
      assert [first | _] = product.segments
      assert ugcs(first) == ["FLC086"]
      assert [%{action: "CAN", phenomenon: "FF", event_tracking_number: 26}] = first.vtec_codes
      assert %Geo.Polygon{coordinates: [ring]} = first.polygon
      assert length(ring) == 5
    end

    test "CAP wrapper with an XML prolog and comment on adjacent lines" do
      xml = String.replace(cap_xml(), "<alert", "<!--source-->\n<alert", global: false)
      product = parse_cap(xml)
      assert product.diagnostics == []
      assert product.wmo_id == "XOUS56"
      assert product.awips_id == "CAPLOX"
      assert %CAP{identifier: "id-1"} = product.cap
    end

    test "whitespace-only blank separators" do
      raw = "WHUS46 KLOX 190416\n \nCFWLOX\n \nBody"
      assert parse!(raw, ~U[2026-12-19 04:16:00Z]).awips_id == "CFWLOX"
    end

    test "no preamble and no AWIPS ID" do
      raw = "WHUS46 KLOX 190416\n\nALZ123-\n\n124-191800-"
      product = parse!(raw, ~U[2026-12-19 04:16:00Z])
      assert [segment | _] = product.segments
      assert ugcs(segment) == ["ALZ123", "ALZ124"]
    end

    test "single-spaced product with no AWIPS ID and a 4-LF gap does not collapse" do
      raw = "WGUS72 KMFL 190427\n\nPara one.\n\nPara two.\n\n\n\n* WHAT...Flooding.\n\nMore.\n\n$$\n"
      product = parse!(raw, ~U[2026-12-19 04:27:00Z])
      assert product.raw_text == raw
      assert Enum.any?(product.segments, &(&1.raw_text =~ "Para one.\n\nPara two."))
    end
  end

  describe "regression: parse_narrative :auto and line_endings option" do
    test "does not collapse on unrelated 4-LF gaps" do
      assert {:ok, n} = NwsText.parse_narrative("WHAT...Flooding\n\nUnrelated.\n\n\n\nFooter")
      assert [%{label: "WHAT", text: "Flooding"}] = n.sections

      text =
        "* WHAT...Minor flooding.\n\nSecond paragraph here.\n\n\n\nPRECAUTIONARY/PREPAREDNESS ACTIONS...\n\nStay safe.\n"

      assert {:ok, n} = NwsText.parse_narrative(text)
      assert %{text: "Minor flooding."} = Enum.find(n.sections, &(&1.label == "WHAT"))
    end

    test "does not treat a leading headline plus paragraph as double-spaced" do
      text = "...FLOOD WARNING CONTINUES\n\nThe river is rising.\n\n* WHAT...Minor flooding.\n"
      assert {:ok, n} = NwsText.parse_narrative(text)
      assert %{text: "Minor flooding."} = Enum.find(n.sections, &(&1.label == "WHAT"))
      assert n.headlines == []
    end

    test "explicit line_endings: :double collapses" do
      text = "* WHAT...Minor flooding is\n\noccurring now.\n"
      assert {:ok, n} = NwsText.parse_narrative(text, line_endings: :double)
      assert [%{label: "WHAT", text: "Minor flooding is\noccurring now."}] = n.sections
    end

    test "explicit :single is accepted and an invalid value is rejected" do
      assert {:ok, _} = NwsText.parse_narrative("* WHAT...x\n", line_endings: :single)

      assert {:error, %NwsText.ParseError{code: :invalid_input}} =
               NwsText.parse_narrative("* WHAT...x\n", line_endings: :bogus)
    end
  end

  describe "regression: CAP polygon validation and messages" do
    test "signed zero is rejected" do
      for text <- ["0,0 -0,0 0,-0", "0,0 -0.0,0.0 0.0,-0.0 1,1"] do
        product = parse_cap(cap_xml(area: polygon_xml(text)))
        assert [%NwsText.Diagnostic{code: :invalid_cap_polygon}] = product.diagnostics
        assert only_area(product).polygons == []
      end
    end

    test "child XML element inside <polygon> is rejected" do
      bad = "<polygon>0,0 0,1 <bad>3,4</bad>1,1</polygon>"
      good = polygon_xml("25.0,-80.0 25.5,-80.5 26.0,-80.0")
      product = parse_cap(cap_xml(area: bad))
      assert [%NwsText.Diagnostic{code: :invalid_cap_polygon}] = product.diagnostics
      assert only_area(product).polygons == []

      product = parse_cap(cap_xml(area: bad <> good))
      assert [%NwsText.Diagnostic{code: :invalid_cap_polygon}] = product.diagnostics
      assert [%Geo.Polygon{}] = only_area(product).polygons
    end

    test "diagnostic messages name the field" do
      for {tag, name} <- [{"effective", "effective"}, {"onset", "onset"}, {"expires", "expires"}] do
        product = parse_cap(cap_xml(info: "<#{tag}>nope</#{tag}>"))
        assert [%{message: message}] = product.diagnostics
        assert message == "invalid CAP #{name} timestamp"
      end

      xml = String.replace(cap_xml(), "<sent>2026-12-19T04:23:32-00:00</sent>", "<sent>nope</sent>")
      assert Enum.any?(parse_cap(xml).diagnostics, &(&1.message == "invalid CAP sent timestamp"))

      product = parse_cap(cap_xml(area: polygon_xml("bad")))
      assert [%{message: "invalid CAP polygon"}] = product.diagnostics
    end
  end

  describe "regression: CAP 1 MB limit applies to original bytes" do
    test "\\r\\n document over 1,000,000 bytes fails even if smaller once \\r is stripped" do
      padding = String.duplicate(String.duplicate("a", 50) <> "\r\n", 19_300)

      xml =
        cap_xml() |> String.replace("\n", "\r\n") |> String.replace("</alert>", "<!--" <> padding <> "-->\r\n</alert>")

      assert byte_size(xml) > 1_000_000
      assert byte_size(String.replace(xml, "\r", "")) <= 1_000_000

      product = parse!("XOUS56 KWBC 190416\r\nCAPLOX\r\n" <> xml, ~U[2026-12-19 04:16:00Z])
      assert Enum.any?(product.diagnostics, &(&1.code == :cap_too_large))
      assert product.cap == nil
    end
  end

  describe "regression: empty CAP elements" do
    test "empty timestamps emit diagnostics and are nil" do
      for {tag, field} <- [{"effective", :effective_at}, {"onset", :onset_at}, {"expires", :expires_at}] do
        product = parse_cap(cap_xml(info: "<#{tag}/>"))
        assert [%NwsText.Diagnostic{code: :invalid_cap_timestamp}] = product.diagnostics
        assert [info] = product.cap.infos
        assert Map.fetch!(info, field) == nil
      end
    end

    test "empty <polygon/> emits a diagnostic and is omitted" do
      product = parse_cap(cap_xml(area: "<polygon/>"))
      assert [%NwsText.Diagnostic{code: :invalid_cap_polygon}] = product.diagnostics
      assert only_area(product).polygons == []
    end

    test "empty <note/> is \"\" while an absent note is nil" do
      assert parse_cap(String.replace(cap_xml(), "<note>a note</note>", "<note/>")).cap.note == ""
      assert parse_cap(String.replace(cap_xml(), "<note>a note</note>", "")).cap.note == nil
    end
  end

  defp line_of(raw, needle) do
    raw
    |> String.split("\n")
    |> Enum.find_index(&String.contains?(&1, needle))
    |> Kernel.+(1)
  end
end
