Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE9E7606A326
	for <linux-firmware@archiver.kernel.org>; Mon,  7 Dec 2026 11:51:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cNIbGsda
Received: by smtp.kernel.org (Postfix)
	id B8BB31F00936; Mon,  7 Dec 2026 11:51:05 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.48
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1796644265;
	b=qhWQdpLgB6kC2S3OlSpJKf6iOTZLoyUwZffPAzviKfMt655/7aqKudF81p6w/2l7fitW
	 u9gcIEYuCvuKWHd7svEa+jAPe/nIO+Z5xXCTRbTCOlBgUz9WR/MVlIB+FdIqQT6HCCVG7
	 Vlk5myNpaEx1gX9LaNVMO/9aOiaWJFRMVS1LscJKp/m2Pj60BtSxkLXx30LnlwYmEZcOc
	 N+0f0hLLpagP8NJ9yAI8MXVOyZraKFP6UZLv9tY/Aofpt/wkFAaEu7KvmoXCmzz2wLULT
	 QDrI9pCm0Ldofg/0La1oI2qeMhkKR0Yj4IPPTFQ1mslfTH6oGZOcVFVYrLYJxaNu8/w==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796644265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=UNO33hCAMbhcq3vEKI0iOBwbugK3Kfw9LdANmq4nJSk=;
	b=EonjDvchA4VDWP4pQVaX1fCDb8kUFHAel/DZ+2ANLBZUktPzanmnKO3Qi5gve92eka3O
	 M2zdsjWVp83TwMvJv7oaLSoek765TfllqS0cSDFpDzlIgJXeAYmsTyWXt6Lbo8kplA7hO
	 02u27mKAC8bb2PI7lf1vSmtfqyqWA76nl56r6M5gab2nKhtvlSVA/Vlyhjrm1eZ/uKQp+
	 0ATV8GkH9kWcTnJY2TJMjQwg8+a8A4i+SQIDxYMEoAZyAub3skGvEWCC2zYWrvVB5ZiBU
	 9Aq2VcjNo1cfaZ206fdNv2BdCY+lCgoN95heb310bSyAwtE16DqTaIkVdFqkxW1x7nw==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cNIbGsda;
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EC8C81F00A07
	for <linux-firmware@kernel.org>; Mon,  7 Dec 2026 11:51:04 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cNIbGsda
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org EC8C81F00A07
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-843cf077f10so4747222a34.1
        for <linux-firmware@kernel.org>; Mon, 07 Dec 2026 03:51:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796644264; cv=none;
        d=google.com; s=arc-20260327;
        b=MSKX5E1GP5dJp54bAldgmWcFd2uvguFt0XdCjnBN/umgUIduUYmmD/GYP+WVelBpU6
         zf3moqbp2o9hnxB/C0TiSPLk4gwU4sXcBa71kr+/+CE7qATwyR0p2XXlkhV1LOTAxYoo
         XuhSxHUsQtqQLHnkFgOGhXJqqILY8n+3fTz9GCBlxKdKcwTJK62FXRvI8UvbPHIdFy/R
         aUPmgfLwED90+ACY0C4dHdO/hndiG260W4BoLkDeGEPrexknNNgkVsZm2kZL62oUo/k5
         3t4rZWNojlz+VXDCFbYDiMqjK4huW42j+DDyTmIAPobeeKmGeOIFihKohIWGd45F1F2A
         sZMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=UNO33hCAMbhcq3vEKI0iOBwbugK3Kfw9LdANmq4nJSk=;
        fh=lZJNIHLJt/paUxUUgcNDC8qiEjdGG8U4Af3yyvwVH5w=;
        b=cjzrnIsxaCcIOVPzLdV0DYI7q+MOfqdLbBkDz6umiR0NWq8+sQPS9A3ianD03Ytoc6
         ehgVyVixyyXOnJT4bnor/mQWRtmJ/rE7EKGtVRNBqSfK85/HqTQyapMBQ90SP96uw11e
         hlas7Sdx05lAxcOeCjyD4xB6SLEGG/7cFVD189oaAouVVR7g+SsA/fIIAFKCfjA6a/pI
         PHaa2kpEZliMwFnODcICb5+k+Yu49X0dTASgcaczlkN75JoMZ9Z6A1LZLQDxbhbty4JW
         Vpu06tBval+sb2Wh8refwI6isWBoYZBBtW0ZCwLk4+Slp28E84IW0ydKUZvIUZWZoJQ9
         JjDw==;
        darn=kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644264; x=1797249064; darn=kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UNO33hCAMbhcq3vEKI0iOBwbugK3Kfw9LdANmq4nJSk=;
        b=cNIbGsdazWFCOwR3KF+FrXJCzaw/bKgUj2H6Rb2FlGXHJOwlVfhqsrLEfUAXyW9/Lv
         NAOMeYB6RXd6p7/Y/6G3Jfnms6q3fy6i3tIaMKK9ps+LroRZ51rVSGUq1w0cNHRwGMO/
         vKuALjALBPa1jBlHs9H7i1bsgrHCLwaCwGTgjR789RnP8MBEmye+CzCQ1uziUpkP5c+Z
         4JXydND/g8VorUl7jaZjAA4lqm2HkHwC439rLhpQoIAky69+KfTSOku8UsTJVxmvbi6k
         S7bqptTe22onvE2MapGrQudaqg2UKT5pcpuoOivBWBMl/k/SjlFu0+9Vzv3wAOxqWh0F
         U6zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644264; x=1797249064;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UNO33hCAMbhcq3vEKI0iOBwbugK3Kfw9LdANmq4nJSk=;
        b=shdg1QZyRplTjtj8UtHC7y9te++/qEvX6IJgOLFq+siafpQzXaO1AKxd2iPrLmaKxv
         CE13HBRP+QEKo1fuqRirPIzLJp7PJfdZeeDxHZncDox96yeMnpaNaw8C8ox1YrTfh9a1
         446TfMNWKkVYOJL6Jn/VIsTSmgPePCsEvc+mVERfeLp/4VomlG7+BgbX7+fEJpBRwLwX
         /1ha8xG/87XdKXqUeKhKxYaxm0qgl+K15h7NqgBBk1UwTyI8xV9jZEADRmjgjU8TsXmO
         jXKY6hl8bC/fNrKKB4G2Hr+zx/I6Mexp4UuNnKLItcN+ToHQnGTkW9ybKUyqHuUgJIVP
         crWw==
X-Gm-Message-State: APuU4Z8Co7CtAtov4c2Xq3L9JNTsg/2wCiTLpQVuoRWGd54nNlbnaXou
	idCxgn1VxguOFjvu6XxlTPfuRO6vtTrNWZtjsdtCKpK1BItrmY7Pk+JDytIp9HqiZ8WtyRN9bIo
	VZX587jqduuiFDzpGmpWBxetV8ab1/K20jZ4OpsDId2xhgONhgpOB6zw6gBjYhbGxu11YkEI=
X-Gm-Gg: AZFdTZeg5iWsOfHNO5jLC3CxmJJoEKxJKCInGfyLDBZR2xh6Pol2E9C1+iwqvNBEGIV
	y8sKDdY8DqeN4z6aYRCUirTCYZrXIWeVkl7oGOxXX6QEMnWavtzVBoWR11nSnpEPRkmrjw+i+Td
	kvPBzqx9wIlRmwK65BdPkSF0IbjqaDnpGFK0MeHTGzEg4CN1/lDJKulDN1AEHbDyyvkcqbTZ4Fp
	Kh0ooWvqK0j1K1flZ1vkAEp6CAZLO/huAJ/gBRDEKbTIH2eqGiyJowCA1BSsLzXssUpjqM+NPXM
	CrY3Oh2i89HVBEhMxhr9TDeOcc/Gewh602UZKSBEUyZsjlLKph2K5jerKIOuN5nCystVaHn0Cye
	ix1QI3DtR1gHlsETtBUw/rek60oTZiM10epAq
X-Received: by 2002:a05:6808:4f67:b0:567:f5d0:741c with SMTP id
 5614622812f47-57f207e2552mr9332008b6e.34.1796644263749; Mon, 07 Dec 2026
 03:51:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAD-QbAjm1E_rFbJkcFYoHKm9fsiX81uSs0Lwq9GfU0u10ZuHTQ@mail.gmail.com>
 <TY4PR01MB56350620E64C85C711A64B3D9DD6572@TY4PR01MB563506.jpnprd01.prod.outlook.com>
In-Reply-To: <TY4PR01MB56350620E64C85C711A64B3D9DD6572@TY4PR01MB563506.jpnprd01.prod.outlook.com>
From: Simon-Pierre Allaire <sp.allaire93@gmail.com>
Date: Mon, 7 Dec 2026 06:50:52 -0500
X-Gm-Features: Aa3M54praSnXPbpoYsGwXuOnDCrGjQi_x1nsxXrOHb6KukjequAQ-hd-NkCSo7I
Message-ID: <CAD-QbAhEfXoTiOwrrxQtq7rF+n-yds1EXMDFWQtYH4F7QpbF+A@mail.gmail.com>
Subject: Re: [External] Request: Lenovo ISH firmware for ThinkPad X9-15p Gen 1
 (PTL, 21VV)
To: vsankar@lenovo.com
Cc: linux-firmware@kernel.org, mpearson@squebb.ca, cchen50@lenovo.com, 
	rjayme2@lenovo.com
Content-Type: multipart/related; boundary="000000000000212214066209d7a4"
X-Spam-Status: No, score=1.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MIME_HTML_MOSTLY,
	SPF_HELO_NONE,SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Level: *
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000212214066209d7a4
Content-Type: multipart/alternative; boundary="000000000000212212066209d7a3"

--000000000000212212066209d7a3
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=F0=9F=8E=89

Simon-Pierre reacted via Gmail
<https://www.google.com/gmail/about/?utm_source=3Dgmail-in-product&utm_medi=
um=3Det&utm_campaign=3Demojireactionemail#app>

On Mon, Dec 7, 2026, 5:21=E2=80=AFa.m. Vishnu Sankar <vsankar@lenovo.com> w=
rote:

> Hi Simon-Pierre,
> Thank you for the detailed information and testing results.
> We will discuss this with our firmware team and obtain the latest
> available ISH firmware for the ThinkPad X9-15p Gen 1. We will then valida=
te
> it on Linux and proceed with upstreaming it to linux-firmware.
> Thank you for offering to help with testing and validation.
> ------------------------------
>
> *Vishnu Sankar*
> Staff Engineer, SW
> Minatomirai Center Bldg, 21F
> 3-6-1 Minatomirai, Nishi-ku, Yokohama, Kanagawa
> <https://www.google.com/maps/search/3-6-1+Minatomirai,+Nishi-ku,+Yokohama=
,+Kanagawa+%0D%0A220-0012+JAPAN?entry=3Dgmail&source=3Dg>
> 220-0012 JAPAN
> <https://www.google.com/maps/search/3-6-1+Minatomirai,+Nishi-ku,+Yokohama=
,+Kanagawa+%0D%0A220-0012+JAPAN?entry=3Dgmail&source=3Dg>
>
> Open-Source Platform Engineering
> Lenovo Japan
>
> [image: Phone]
>  [image: Email]*vsankar@lenovo.com* <%22%20+%20sEmail%20+%20%22>
>
>
>
> *Lenovo.com* <http://www.lenovo.com/>
> *Facebook* <http://www.facebook.com/lenovo> | *Instagram*
> <https://instagram.com/lenovo> | *LinkedIn*
> <https://www.linkedin.com/company/lenovo> | *TikTok*
> <https://www.tiktok.com/@lenovo> | *X* <https://twitter.com/lenovo> |
> *YouTube* <https://www.youtube.com/lenovovision> | *Privacy*
> <https://www.lenovo.com/gb/en/privacy-selector/>
>
>
>
>
> ------------------------------
> *From:* Simon-Pierre Allaire <sp.allaire93@gmail.com>
> *Sent:* 07 December 2026 13:02
> *To:* Vishnu Sankar <vsankar@lenovo.com>
> *Cc:* linux-firmware@kernel.org <linux-firmware@kernel.org>
> *Subject:* [External] Request: Lenovo ISH firmware for ThinkPad X9-15p
> Gen 1 (PTL, 21VV)
>
>
> Hi Vishnu,
>
> Thanks for upstreaming the Lenovo ISH images. Could the ThinkPad X9-15p
> Gen 1 (Panther Lake, MT 21VV) get one too? linux-firmware has no image fo=
r
> it yet, so the kernel falls back to the generic intel/ish/ish_ptl.bin,
> which the ISH rejects:
>
> intel_ish_ipc 0000:00:12.0: ISH loader: cmd 2 failed 10
>
> and the sensors behind the ISH (human presence, hinge, ALS) never appear.
>
> The image from Lenovo's own Windows package works:
>
>    - Package: "Intel Integrated Sensor Solution" n4qhi16w_v2.exe
>    (v5.8.56/57, 2026-03-10), from
>    https://download.lenovo.com/catalog/21VV_Win11.xml
>    - File: Lenovo/FwImage/0004/ishS_SI_5.8.1.7779.bin
>    - Size 780800, sha256
>    e6b42bc5c0cd4814c92890501ca17126595589ad54a7260f7047598b7eb67264
>
> Installed as intel/ish/ish_ptl_53c4ffad_126d57fb.bin:
>
>    - 53c4ffad =3D crc32(sys_vendor "LENOVO")
>    - 126d57fb =3D crc32(product_sku "LENOVO_MT_21VV_BU_Think_FM_ThinkPad
>    X9-15p Gen 1")
>    - (c7fe11ef =3D crc32(product_name "21VVCTO1WW"), if a product_name li=
nk
>    is preferred)
>
> Result on kernel 7.0.0-44-generic (Ubuntu 26.04), BIOS N4QET38W (1.17):
>
> ISH loader: load firmware: intel/ish/ish_ptl_53c4ffad_126d57fb.bin
> ISH loader: firmware loaded. size:780800
> ISH loader: FW base version: 5.8.1.7779
> ISH loader: FW project version: 1.0.0.13192
> ish-hid ...: [hid-ish]: enum_devices_done OK, num_hid_devices=3D2
>
> The human presence sensor reports correctly through hid-sensor-prox / IIO=
,
> and has worked on every boot since I installed it on 2026-12-04 (used to
> dim and lock when away), including across suspend/resume.
>
> A WHENCE entry along the lines of the T14s 2-in-1 Gen 2 one would cover
> it, e.g.:
>
> File: LENOVO/ish/ish_ptl_lenovo_X9-15p_gen1_5.8.1.7779.bin
> Link: intel/ish/ish_ptl_53c4ffad_126d57fb.bin -> ../../LENOVO/ish/ish_ptl=
_lenovo_X9-15p_gen1_5.8.1.7779.bin
>
> Happy to test a submission and give a Tested-by.
>
> Thanks,
> Simon-Pierre Allaire
>

--000000000000212212066209d7a3
Content-Type: text/vnd.google.email-reaction+json; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

{
  "emoji": "=F0=9F=8E=89",
  "version": 1
}
--000000000000212212066209d7a3
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div><p style=3D"font-size:50px;margin-top:0;margin-bottom:0">=F0=9F=8E=89<=
/p><p style=3D"margin-top:10px;margin-bottom:0">Simon-Pierre reacted via <a=
 style=3D"color:unset;text-decoration:underline" href=3D"https://www.google=
.com/gmail/about/?utm_source=3Dgmail-in-product&amp;utm_medium=3Det&amp;utm=
_campaign=3Demojireactionemail#app">Gmail</a></p></div><br><div class=3D"gm=
ail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On M=
on, Dec 7, 2026, 5:21=E2=80=AFa.m. Vishnu Sankar &lt;<a href=3D"mailto:vsan=
kar@lenovo.com">vsankar@lenovo.com</a>&gt; wrote:<br></div><blockquote clas=
s=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pad=
ding-left:1ex">




<div dir=3D"ltr">
<div style=3D"line-height:20px;margin-top:1em;margin-bottom:1em;font-family=
:Aptos,Aptos_EmbeddedFont,Aptos_MSFontService,Calibri,Helvetica,sans-serif;=
font-size:12pt;color:rgb(0,0,0)">
Hi Simon-Pierre,</div>
<div style=3D"line-height:20px;margin-top:1em;margin-bottom:1em;font-family=
:Aptos,Aptos_EmbeddedFont,Aptos_MSFontService,Calibri,Helvetica,sans-serif;=
font-size:12pt;color:rgb(0,0,0)">
Thank you for the detailed information and testing results.</div>
<div style=3D"line-height:20px;margin-top:1em;margin-bottom:1em;font-family=
:Aptos,Aptos_EmbeddedFont,Aptos_MSFontService,Calibri,Helvetica,sans-serif;=
font-size:12pt;color:rgb(0,0,0)">
We will discuss this with our firmware team and obtain the latest available=
 ISH firmware for the ThinkPad X9-15p Gen 1. We will then validate it on Li=
nux and proceed with upstreaming it to linux-firmware.</div>
<div style=3D"line-height:20px;margin-top:1em;margin-bottom:1em;font-family=
:Aptos,Aptos_EmbeddedFont,Aptos_MSFontService,Calibri,Helvetica,sans-serif;=
font-size:12pt;color:rgb(0,0,0)">
Thank you for offering to help with testing and validation.</div>
<div id=3D"m_-6103616708866385687Signature">
<table cellspacing=3D"0" cellpadding=3D"0" border=3D"0" style=3D"box-sizing=
:border-box;border-collapse:collapse;border-spacing:0px">
<tbody>
<tr>
<td colspan=3D"3" style=3D"padding:0cm">
<div style=3D"margin-top:15pt;margin-bottom:9pt">
<hr align=3D"center" size=3D"1" style=3D"margin-right:0cm;margin-left:0cm;w=
idth:100%">
</div>
</td>
</tr>
<tr>
<td style=3D"padding:0cm;vertical-align:top;width:300pt">
<table cellspacing=3D"0" cellpadding=3D"0" border=3D"0" style=3D"width:300p=
t;box-sizing:border-box;border-collapse:collapse;border-spacing:0px">
<tbody>
<tr>
<td style=3D"padding:0cm;vertical-align:top;width:150pt">
<p style=3D"margin:0px 0cm"><span style=3D"font-family:Arial,sans-serif;fon=
t-size:10pt;color:rgb(64,64,64)"><b>Vishnu Sankar</b></span><span style=3D"=
font-family:Calibri,sans-serif;font-size:11pt"><br>
</span><span style=3D"font-family:Arial,sans-serif;font-size:9pt;color:rgb(=
64,64,64)">Staff Engineer, SW</span><span style=3D"font-family:Calibri,sans=
-serif;font-size:11pt"><br>
</span><span style=3D"font-family:Arial,sans-serif;font-size:9pt;color:rgb(=
64,64,64)">Minatomirai Center Bldg, 21F<br>
<a href=3D"https://www.google.com/maps/search/3-6-1+Minatomirai,+Nishi-ku,+=
Yokohama,+Kanagawa+%0D%0A220-0012+JAPAN?entry=3Dgmail&amp;source=3Dg">3-6-1=
 Minatomirai, Nishi-ku, Yokohama, Kanagawa</a><br><a href=3D"https://www.go=
ogle.com/maps/search/3-6-1+Minatomirai,+Nishi-ku,+Yokohama,+Kanagawa+%0D%0A=
220-0012+JAPAN?entry=3Dgmail&amp;source=3Dg">
220-0012 JAPAN</a><br>
</span><span style=3D"font-family:Calibri,sans-serif;font-size:11pt"><br>
</span><span style=3D"font-family:Arial,sans-serif;font-size:9pt;color:rgb(=
64,64,64)">Open-Source Platform Engineering<br>
Lenovo Japan</span></p>
</td>
<td style=3D"padding:0cm;vertical-align:top;width:150pt">
<p style=3D"margin:0cm;font-family:Calibri,sans-serif;font-size:11pt">
<img alt=3D"Phone" width=3D"14" style=3D"width:14px;height:auto;max-width:1=
00%;margin:0px;box-sizing:border-box" size=3D"2027" src=3D"cid:bf395cd2-467=
b-4bf6-b899-b12a71f9c60a"><br>
=C2=A0<img alt=3D"Email" width=3D"14" style=3D"width:14px;height:auto;max-w=
idth:100%;margin:0px;box-sizing:border-box" size=3D"1628" src=3D"cid:8c6106=
11-ed9d-4b2f-8adc-add72188638a"><span style=3D"font-family:Arial,sans-serif=
;font-size:9pt;color:rgb(64,64,64)"><a href=3D"mailto:%22%20+%20sEmail%20+%=
20%22" style=3D"color:rgb(64,64,64);margin-top:0px;margin-bottom:0px" targe=
t=3D"_blank" rel=3D"noreferrer"><u>vsankar@lenovo.com</u></a></span></p>
</td>
</tr>
<tr>
<td colspan=3D"2" style=3D"padding:0cm">
<p style=3D"margin:0cm;font-family:Calibri,sans-serif;font-size:11pt">
=C2=A0</p>
</td>
</tr>
<tr>
<td colspan=3D"2" style=3D"padding:0cm;vertical-align:top">
<p style=3D"margin:0cm;font-family:Calibri,sans-serif;font-size:11pt">
<span style=3D"font-family:Arial,sans-serif;font-size:8pt;color:rgb(64,64,6=
4)"><a href=3D"http://www.lenovo.com/" style=3D"color:rgb(64,64,64);margin-=
top:0px;margin-bottom:0px" target=3D"_blank" rel=3D"noreferrer"><u>Lenovo.c=
om</u></a><br>
<a href=3D"http://www.facebook.com/lenovo" style=3D"color:rgb(64,64,64);mar=
gin-top:0px;margin-bottom:0px" target=3D"_blank" rel=3D"noreferrer"><u>Face=
book</u></a></span><span style=3D"font-family:Arial,sans-serif;font-size:5p=
t;color:rgb(64,64,64)">=C2=A0</span><span style=3D"font-family:Arial,sans-s=
erif;font-size:8pt;color:rgb(64,64,64)">|</span><span style=3D"font-family:=
Arial,sans-serif;font-size:5pt;color:rgb(64,64,64)">=C2=A0</span><span styl=
e=3D"font-family:Arial,sans-serif;font-size:8pt;color:rgb(64,64,64)"><a hre=
f=3D"https://instagram.com/lenovo" style=3D"color:rgb(64,64,64);margin-top:=
0px;margin-bottom:0px" target=3D"_blank" rel=3D"noreferrer"><u>Instagram</u=
></a></span><span style=3D"font-family:Arial,sans-serif;font-size:5pt;color=
:rgb(64,64,64)">=C2=A0</span><span style=3D"font-family:Arial,sans-serif;fo=
nt-size:8pt;color:rgb(64,64,64)">|</span><span style=3D"font-family:Arial,s=
ans-serif;font-size:5pt;color:rgb(64,64,64)">=C2=A0</span><span style=3D"fo=
nt-family:Arial,sans-serif;font-size:8pt;color:rgb(64,64,64)"><a href=3D"ht=
tps://www.linkedin.com/company/lenovo" style=3D"color:rgb(64,64,64);margin-=
top:0px;margin-bottom:0px" target=3D"_blank" rel=3D"noreferrer"><u>LinkedIn=
</u></a></span><span style=3D"font-family:Arial,sans-serif;font-size:5pt;co=
lor:rgb(64,64,64)">=C2=A0</span><span style=3D"font-family:Arial,sans-serif=
;font-size:8pt;color:rgb(64,64,64)">|</span><span style=3D"font-family:Aria=
l,sans-serif;font-size:5pt;color:rgb(64,64,64)">=C2=A0</span><span style=3D=
"font-family:Arial,sans-serif;font-size:8pt;color:rgb(64,64,64)"><a href=3D=
"https://www.tiktok.com/@lenovo" style=3D"color:rgb(64,64,64);margin-top:0p=
x;margin-bottom:0px" target=3D"_blank" rel=3D"noreferrer"><u>TikTok</u></a>=
</span><span style=3D"font-family:Arial,sans-serif;font-size:5pt;color:rgb(=
64,64,64)">=C2=A0</span><span style=3D"font-family:Arial,sans-serif;font-si=
ze:8pt;color:rgb(64,64,64)">|</span><span style=3D"font-family:Arial,sans-s=
erif;font-size:5pt;color:rgb(64,64,64)">=C2=A0</span><span style=3D"font-fa=
mily:Arial,sans-serif;font-size:8pt;color:rgb(64,64,64)"><a href=3D"https:/=
/twitter.com/lenovo" style=3D"color:rgb(64,64,64);margin-top:0px;margin-bot=
tom:0px" target=3D"_blank" rel=3D"noreferrer"><u>X</u></a></span><span styl=
e=3D"font-family:Arial,sans-serif;font-size:5pt;color:rgb(64,64,64)">=C2=A0=
</span><span style=3D"font-family:Arial,sans-serif;font-size:8pt;color:rgb(=
64,64,64)">|</span><span style=3D"font-family:Arial,sans-serif;font-size:5p=
t;color:rgb(64,64,64)">=C2=A0</span><span style=3D"font-family:Arial,sans-s=
erif;font-size:8pt;color:rgb(64,64,64)"><a href=3D"https://www.youtube.com/=
lenovovision" style=3D"color:rgb(64,64,64);margin-top:0px;margin-bottom:0px=
" target=3D"_blank" rel=3D"noreferrer"><u>YouTube</u></a></span><span style=
=3D"font-family:Arial,sans-serif;font-size:5pt;color:rgb(64,64,64)">=C2=A0<=
/span><span style=3D"font-family:Arial,sans-serif;font-size:8pt;color:rgb(6=
4,64,64)">|</span><span style=3D"font-family:Arial,sans-serif;font-size:5pt=
;color:rgb(64,64,64)">=C2=A0</span><span style=3D"font-family:Arial,sans-se=
rif;font-size:8pt;color:rgb(64,64,64)"><a href=3D"https://www.lenovo.com/gb=
/en/privacy-selector/" style=3D"color:rgb(64,64,64);margin-top:0px;margin-b=
ottom:0px" target=3D"_blank" rel=3D"noreferrer"><u>Privacy</u></a></span></=
p>
</td>
</tr>
</tbody>
</table>
</td>
<td style=3D"background-color:white;padding:0cm;vertical-align:top">
<div align=3D"right">
<table cellspacing=3D"0" cellpadding=3D"0" border=3D"0" style=3D"box-sizing=
:border-box;border-collapse:collapse;border-spacing:0px">
<tbody>
<tr>
<td style=3D"padding:0cm;vertical-align:top">
<p style=3D"margin:0cm;font-family:Calibri,sans-serif;font-size:11pt">
<img width=3D"324" style=3D"width:324px;height:auto;max-width:100%;margin:0=
px;box-sizing:border-box" size=3D"9878" src=3D"cid:32075c68-275e-4733-8f8d-=
4c040bfe21a2"></p>
</td>
</tr>
</tbody>
</table>
</div>
</td>
<td style=3D"padding:0cm"></td>
</tr>
</tbody>
</table>
<p style=3D"margin:0cm;font-family:Calibri,sans-serif;font-size:11pt">
=C2=A0</p>
<p style=3D"margin:0cm;font-family:Calibri,sans-serif;font-size:11pt">
=C2=A0</p>
</div>
<div id=3D"m_-6103616708866385687appendonsend"></div>
<hr style=3D"display:inline-block;width:98%">
<div id=3D"m_-6103616708866385687divRplyFwdMsg" dir=3D"ltr"><font face=3D"C=
alibri, sans-serif" style=3D"font-size:11pt" color=3D"#000000"><b>From:</b>=
 Simon-Pierre Allaire &lt;<a href=3D"mailto:sp.allaire93@gmail.com" target=
=3D"_blank" rel=3D"noreferrer">sp.allaire93@gmail.com</a>&gt;<br>
<b>Sent:</b> 07 December 2026 13:02<br>
<b>To:</b> Vishnu Sankar &lt;<a href=3D"mailto:vsankar@lenovo.com" target=
=3D"_blank" rel=3D"noreferrer">vsankar@lenovo.com</a>&gt;<br>
<b>Cc:</b> <a href=3D"mailto:linux-firmware@kernel.org" target=3D"_blank" r=
el=3D"noreferrer">linux-firmware@kernel.org</a> &lt;<a href=3D"mailto:linux=
-firmware@kernel.org" target=3D"_blank" rel=3D"noreferrer">linux-firmware@k=
ernel.org</a>&gt;<br>
<b>Subject:</b> [External] Request: Lenovo ISH firmware for ThinkPad X9-15p=
 Gen 1 (PTL, 21VV)</font>
<div>=C2=A0</div>
</div>
<div>
<div dir=3D"ltr">
<p>Hi Vishnu,</p>
<p>Thanks for upstreaming the Lenovo ISH images. Could the ThinkPad X9-15p =
Gen 1 (Panther Lake, MT 21VV) get one too? linux-firmware has no image for =
it yet, so the kernel falls back to the generic intel/ish/ish_ptl.bin, whic=
h the ISH rejects:</p>
<pre><code>intel_ish_ipc 0000:00:12.0: ISH loader: cmd 2 failed 10
</code></pre>
<p>and the sensors behind the ISH (human presence, hinge, ALS) never appear=
.</p>
<p>The image from Lenovo&#39;s own Windows package works:</p>
<ul>
<li>Package: &quot;Intel Integrated Sensor Solution&quot; n4qhi16w_v2.exe (=
v5.8.56/57, 2026-03-10), from
<a href=3D"https://download.lenovo.com/catalog/21VV_Win11.xml" rel=3D"noope=
ner nofollow noreferrer" target=3D"_blank">
https://download.lenovo.com/catalog/21VV_Win11.xml</a></li><li>File: Lenovo=
/FwImage/0004/ishS_SI_5.8.1.7779.bin</li><li>Size 780800, sha256 e6b42bc5c0=
cd4814c92890501ca17126595589ad54a7260f7047598b7eb67264</li></ul>
<p>Installed as intel/ish/ish_ptl_53c4ffad_126d57fb.bin:</p>
<ul>
<li>53c4ffad =3D crc32(sys_vendor &quot;LENOVO&quot;)</li><li>126d57fb =3D =
crc32(product_sku &quot;LENOVO_MT_21VV_BU_Think_FM_ThinkPad X9-15p Gen 1&qu=
ot;)</li><li>(c7fe11ef =3D crc32(product_name &quot;21VVCTO1WW&quot;), if a=
 product_name link is preferred)</li></ul>
<p>Result on kernel 7.0.0-44-generic (Ubuntu 26.04), BIOS N4QET38W (1.17):<=
/p>
<pre><code>ISH loader: load firmware: intel/ish/ish_ptl_53c4ffad_126d57fb.b=
in
ISH loader: firmware loaded. size:780800
ISH loader: FW base version: 5.8.1.7779
ISH loader: FW project version: 1.0.0.13192
ish-hid ...: [hid-ish]: enum_devices_done OK, num_hid_devices=3D2
</code></pre>
<p>The human presence sensor reports correctly through hid-sensor-prox / II=
O, and has worked on every boot since I installed it on 2026-12-04 (used to=
 dim and lock when away), including across suspend/resume.</p>
<p>A WHENCE entry along the lines of the T14s 2-in-1 Gen 2 one would cover =
it, e.g.:</p>
<pre><code>File: LENOVO/ish/ish_ptl_lenovo_X9-15p_gen1_5.8.1.7779.bin
Link: intel/ish/ish_ptl_53c4ffad_126d57fb.bin -&gt; ../../LENOVO/ish/ish_pt=
l_lenovo_X9-15p_gen1_5.8.1.7779.bin
</code></pre>
<p>Happy to test a submission and give a Tested-by.</p>
<p>Thanks,<br>
Simon-Pierre Allaire<span name=3D""></span></p>
</div>
</div>
</div>

</blockquote></div>

--000000000000212212066209d7a3--
--000000000000212214066209d7a4
Content-Type: image/png; name="image.png"
Content-Disposition: inline; filename="image.png"
Content-Transfer-Encoding: base64
Content-ID: <bf395cd2-467b-4bf6-b899-b12a71f9c60a>
X-Attachment-Id: 

iVBORw0KGgoAAAANSUhEUgAAAEsAAAAzCAYAAADfP/VGAAAACXBIWXMAAAsTAAALEwEAmpwYAAAG
uWlUWHRYTUw6Y29tLmFkb2JlLnhtcAAAAAAAPD94cGFja2V0IGJlZ2luPSLvu78iIGlkPSJXNU0w
TXBDZWhpSHpyZVN6TlRjemtjOWQiPz4gPHg6eG1wbWV0YSB4bWxuczp4PSJhZG9iZTpuczptZXRh
LyIgeDp4bXB0az0iQWRvYmUgWE1QIENvcmUgNi4wLWMwMDYgNzkuZGFiYWNiYiwgMjAyMS8wNC8x
NC0wMDozOTo0NCAgICAgICAgIj4gPHJkZjpSREYgeG1sbnM6cmRmPSJodHRwOi8vd3d3LnczLm9y
Zy8xOTk5LzAyLzIyLXJkZi1zeW50YXgtbnMjIj4gPHJkZjpEZXNjcmlwdGlvbiByZGY6YWJvdXQ9
IiIgeG1sbnM6eG1wPSJodHRwOi8vbnMuYWRvYmUuY29tL3hhcC8xLjAvIiB4bWxuczpkYz0iaHR0
cDovL3B1cmwub3JnL2RjL2VsZW1lbnRzLzEuMS8iIHhtbG5zOnBob3Rvc2hvcD0iaHR0cDovL25z
LmFkb2JlLmNvbS9waG90b3Nob3AvMS4wLyIgeG1sbnM6eG1wTU09Imh0dHA6Ly9ucy5hZG9iZS5j
b20veGFwLzEuMC9tbS8iIHhtbG5zOnN0RXZ0PSJodHRwOi8vbnMuYWRvYmUuY29tL3hhcC8xLjAv
c1R5cGUvUmVzb3VyY2VFdmVudCMiIHhtcDpDcmVhdG9yVG9vbD0iQWRvYmUgUGhvdG9zaG9wIDIy
LjQgKE1hY2ludG9zaCkiIHhtcDpDcmVhdGVEYXRlPSIyMDIzLTA5LTE0VDE3OjEyOjUzKzA4OjAw
IiB4bXA6TW9kaWZ5RGF0ZT0iMjAyMy0wOS0xOVQxNDowODoxOCswODowMCIgeG1wOk1ldGFkYXRh
RGF0ZT0iMjAyMy0wOS0xOVQxNDowODoxOCswODowMCIgZGM6Zm9ybWF0PSJpbWFnZS9wbmciIHBo
b3Rvc2hvcDpDb2xvck1vZGU9IjMiIHBob3Rvc2hvcDpJQ0NQcm9maWxlPSJzUkdCIElFQzYxOTY2
LTIuMSIgeG1wTU06SW5zdGFuY2VJRD0ieG1wLmlpZDphYTAwYjViMC02ZTk2LTRlY2ItODcwZS1l
ODI5NjM3N2I1NTkiIHhtcE1NOkRvY3VtZW50SUQ9InhtcC5kaWQ6MDM5Nzc3NjctY2FiMC00YjBj
LTliNGMtOWEzZjA5MjRlODk3IiB4bXBNTTpPcmlnaW5hbERvY3VtZW50SUQ9InhtcC5kaWQ6MDM5
Nzc3NjctY2FiMC00YjBjLTliNGMtOWEzZjA5MjRlODk3Ij4gPHhtcE1NOkhpc3Rvcnk+IDxyZGY6
U2VxPiA8cmRmOmxpIHN0RXZ0OmFjdGlvbj0iY3JlYXRlZCIgc3RFdnQ6aW5zdGFuY2VJRD0ieG1w
LmlpZDowMzk3Nzc2Ny1jYWIwLTRiMGMtOWI0Yy05YTNmMDkyNGU4OTciIHN0RXZ0OndoZW49IjIw
MjMtMDktMTRUMTc6MTI6NTMrMDg6MDAiIHN0RXZ0OnNvZnR3YXJlQWdlbnQ9IkFkb2JlIFBob3Rv
c2hvcCAyMi40IChNYWNpbnRvc2gpIi8+IDxyZGY6bGkgc3RFdnQ6YWN0aW9uPSJzYXZlZCIgc3RF
dnQ6aW5zdGFuY2VJRD0ieG1wLmlpZDoxNTZjMWM4Zi1kNjI4LTQ3ZTMtODYwYy0wNjUyNWJhNWRh
MTIiIHN0RXZ0OndoZW49IjIwMjMtMDktMTlUMTQ6MDQ6MDMrMDg6MDAiIHN0RXZ0OnNvZnR3YXJl
QWdlbnQ9IkFkb2JlIFBob3Rvc2hvcCAyMi40IChNYWNpbnRvc2gpIiBzdEV2dDpjaGFuZ2VkPSIv
Ii8+IDxyZGY6bGkgc3RFdnQ6YWN0aW9uPSJzYXZlZCIgc3RFdnQ6aW5zdGFuY2VJRD0ieG1wLmlp
ZDphYTAwYjViMC02ZTk2LTRlY2ItODcwZS1lODI5NjM3N2I1NTkiIHN0RXZ0OndoZW49IjIwMjMt
MDktMTlUMTQ6MDg6MTgrMDg6MDAiIHN0RXZ0OnNvZnR3YXJlQWdlbnQ9IkFkb2JlIFBob3Rvc2hv
cCAyMi40IChNYWNpbnRvc2gpIiBzdEV2dDpjaGFuZ2VkPSIvIi8+IDwvcmRmOlNlcT4gPC94bXBN
TTpIaXN0b3J5PiA8L3JkZjpEZXNjcmlwdGlvbj4gPC9yZGY6UkRGPiA8L3g6eG1wbWV0YT4gPD94
cGFja2V0IGVuZD0iciI/Pk6xYQoAAADYSURBVGiB7dfBDcIwEAXRv4gC6AQ6gBIpAToJHVACJaSD
5R4uGSMFIc07Wo7XGikHV3dH6+yXC1U1JTlvfxXk0d2XrYfuth74z4wFGAswFmAswFiAsQBjAcYC
avncqapTksPgedckx5V770lug3Pm7n4Ofjvs47nzzSWqagbbX909jc76BX9DwFiAsQBjAcYCjAUY
CzAWYCzAWICxAGMBxgKMBRgLMBZgLMBYgLEAYwHGAowFGAswFmAswFiAsQBjAcYCjAUYCzAWYCzA
WICxAGMBxgKMBbwBNAsbwPtT/JMAAAAASUVORK5CYII=
--000000000000212214066209d7a4
Content-Type: image/png; name="image.png"
Content-Disposition: inline; filename="image.png"
Content-Transfer-Encoding: base64
Content-ID: <8c610611-ed9d-4b2f-8adc-add72188638a>
X-Attachment-Id: 

iVBORw0KGgoAAAANSUhEUgAAAEsAAAAzCAYAAADfP/VGAAAACXBIWXMAAAsTAAALEwEAmpwYAAAF
G2lUWHRYTUw6Y29tLmFkb2JlLnhtcAAAAAAAPD94cGFja2V0IGJlZ2luPSLvu78iIGlkPSJXNU0w
TXBDZWhpSHpyZVN6TlRjemtjOWQiPz4gPHg6eG1wbWV0YSB4bWxuczp4PSJhZG9iZTpuczptZXRh
LyIgeDp4bXB0az0iQWRvYmUgWE1QIENvcmUgNi4wLWMwMDYgNzkuZGFiYWNiYiwgMjAyMS8wNC8x
NC0wMDozOTo0NCAgICAgICAgIj4gPHJkZjpSREYgeG1sbnM6cmRmPSJodHRwOi8vd3d3LnczLm9y
Zy8xOTk5LzAyLzIyLXJkZi1zeW50YXgtbnMjIj4gPHJkZjpEZXNjcmlwdGlvbiByZGY6YWJvdXQ9
IiIgeG1sbnM6eG1wPSJodHRwOi8vbnMuYWRvYmUuY29tL3hhcC8xLjAvIiB4bWxuczpkYz0iaHR0
cDovL3B1cmwub3JnL2RjL2VsZW1lbnRzLzEuMS8iIHhtbG5zOnBob3Rvc2hvcD0iaHR0cDovL25z
LmFkb2JlLmNvbS9waG90b3Nob3AvMS4wLyIgeG1sbnM6eG1wTU09Imh0dHA6Ly9ucy5hZG9iZS5j
b20veGFwLzEuMC9tbS8iIHhtbG5zOnN0RXZ0PSJodHRwOi8vbnMuYWRvYmUuY29tL3hhcC8xLjAv
c1R5cGUvUmVzb3VyY2VFdmVudCMiIHhtcDpDcmVhdG9yVG9vbD0iQWRvYmUgUGhvdG9zaG9wIDIy
LjQgKE1hY2ludG9zaCkiIHhtcDpDcmVhdGVEYXRlPSIyMDIzLTA5LTE0VDE3OjEyOjUzKzA4OjAw
IiB4bXA6TW9kaWZ5RGF0ZT0iMjAyMy0wOS0xOVQxNDowNDo1NiswODowMCIgeG1wOk1ldGFkYXRh
RGF0ZT0iMjAyMy0wOS0xOVQxNDowNDo1NiswODowMCIgZGM6Zm9ybWF0PSJpbWFnZS9wbmciIHBo
b3Rvc2hvcDpDb2xvck1vZGU9IjMiIHBob3Rvc2hvcDpJQ0NQcm9maWxlPSJzUkdCIElFQzYxOTY2
LTIuMSIgeG1wTU06SW5zdGFuY2VJRD0ieG1wLmlpZDpiNmI4ZTI2NC02YzQ2LTRiZWUtODA5MS0y
NTFmZTU4ZmFmODciIHhtcE1NOkRvY3VtZW50SUQ9InhtcC5kaWQ6YjZiOGUyNjQtNmM0Ni00YmVl
LTgwOTEtMjUxZmU1OGZhZjg3IiB4bXBNTTpPcmlnaW5hbERvY3VtZW50SUQ9InhtcC5kaWQ6YjZi
OGUyNjQtNmM0Ni00YmVlLTgwOTEtMjUxZmU1OGZhZjg3Ij4gPHhtcE1NOkhpc3Rvcnk+IDxyZGY6
U2VxPiA8cmRmOmxpIHN0RXZ0OmFjdGlvbj0iY3JlYXRlZCIgc3RFdnQ6aW5zdGFuY2VJRD0ieG1w
LmlpZDpiNmI4ZTI2NC02YzQ2LTRiZWUtODA5MS0yNTFmZTU4ZmFmODciIHN0RXZ0OndoZW49IjIw
MjMtMDktMTRUMTc6MTI6NTMrMDg6MDAiIHN0RXZ0OnNvZnR3YXJlQWdlbnQ9IkFkb2JlIFBob3Rv
c2hvcCAyMi40IChNYWNpbnRvc2gpIi8+IDwvcmRmOlNlcT4gPC94bXBNTTpIaXN0b3J5PiA8L3Jk
ZjpEZXNjcmlwdGlvbj4gPC9yZGY6UkRGPiA8L3g6eG1wbWV0YT4gPD94cGFja2V0IGVuZD0iciI/
Pk3DJBQAAADnSURBVGiB7dtBCsIwFAbhRDxYvZmeTHuT3uR3Iy5sFx14sQrzbQsvMLQQ0rYnaZ96
71Nr7b66cLw5yXTU4qejFv5HxgKMBRgLMBZgLMBYgLEAYwHniiFJesWcX+edBRgLMBZgLMBYgLEA
YwHGAko2pa9j6FGWJMvA+buVxGpjz+tvrbXrwPm7+RgCxgKMBRgLMBZgLMBYgLGAqk3pXDRnyzJw
NlJ1Bj9VzPl1PoaAsQBjAcYCjAUYCzAWYCzAWEDVC4v1x/TjXJI8vrjem3cWYCzAWICxAGMBxgKM
BRgLMBbQt/5k1bYnyD4fBzUDe7MAAAAASUVORK5CYII=
--000000000000212214066209d7a4
Content-Type: image/png; name="image.png"
Content-Disposition: inline; filename="image.png"
Content-Transfer-Encoding: base64
Content-ID: <32075c68-275e-4733-8f8d-4c040bfe21a2>
X-Attachment-Id: 

iVBORw0KGgoAAAANSUhEUgAAAUQAAACkCAYAAADv2VfwAAAAGXRFWHRTb2Z0d2FyZQBBZG9iZSBJ
bWFnZVJlYWR5ccllPAAAA4BpVFh0WE1MOmNvbS5hZG9iZS54bXAAAAAAADw/eHBhY2tldCBiZWdp
bj0i77u/IiBpZD0iVzVNME1wQ2VoaUh6cmVTek5UY3prYzlkIj8+IDx4OnhtcG1ldGEgeG1sbnM6
eD0iYWRvYmU6bnM6bWV0YS8iIHg6eG1wdGs9IkFkb2JlIFhNUCBDb3JlIDUuNi1jMTQ4IDc5LjE2
NDAzNiwgMjAxOS8wOC8xMy0wMTowNjo1NyAgICAgICAgIj4gPHJkZjpSREYgeG1sbnM6cmRmPSJo
dHRwOi8vd3d3LnczLm9yZy8xOTk5LzAyLzIyLXJkZi1zeW50YXgtbnMjIj4gPHJkZjpEZXNjcmlw
dGlvbiByZGY6YWJvdXQ9IiIgeG1sbnM6eG1wTU09Imh0dHA6Ly9ucy5hZG9iZS5jb20veGFwLzEu
MC9tbS8iIHhtbG5zOnN0UmVmPSJodHRwOi8vbnMuYWRvYmUuY29tL3hhcC8xLjAvc1R5cGUvUmVz
b3VyY2VSZWYjIiB4bWxuczp4bXA9Imh0dHA6Ly9ucy5hZG9iZS5jb20veGFwLzEuMC8iIHhtcE1N
Ok9yaWdpbmFsRG9jdW1lbnRJRD0ieG1wLmRpZDoyMzcwQjk0OENGNDMxMUU0ODdFRkU5QTJBN0Ew
NTk0OCIgeG1wTU06RG9jdW1lbnRJRD0ieG1wLmRpZDo1NzhDMjVCRjZBQjkxMUVBOEQ5NTg4OUMx
NDFFNzNGOSIgeG1wTU06SW5zdGFuY2VJRD0ieG1wLmlpZDo1NzhDMjVCRTZBQjkxMUVBOEQ5NTg4
OUMxNDFFNzNGOSIgeG1wOkNyZWF0b3JUb29sPSJBZG9iZSBQaG90b3Nob3AgQ0MgMjAxOSAoV2lu
ZG93cykiPiA8eG1wTU06RGVyaXZlZEZyb20gc3RSZWY6aW5zdGFuY2VJRD0ieG1wLmlpZDowYzAx
ZDMyMC04YWY0LTRhNGItODQzOC01MjBjOWFlN2IzMzIiIHN0UmVmOmRvY3VtZW50SUQ9ImFkb2Jl
OmRvY2lkOnBob3Rvc2hvcDplNzBiYmRkYy1iNTczLThiNGEtODc5ZS03ZjAzZGM3NjU0ZTEiLz4g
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
aKMtkZwAAAAASUVORK5CYII=
--000000000000212214066209d7a4--
