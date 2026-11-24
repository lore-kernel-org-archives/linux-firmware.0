Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49D2C606A31E
	for <linux-firmware@archiver.kernel.org>; Tue, 24 Nov 2026 17:27:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J6ENnQX9;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ib1jASb0
Received: by smtp.kernel.org (Postfix)
	id A52BC1F000CF; Tue, 24 Nov 2026 17:27:38 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795541258;
	b=dfMaVDuYz67abBuKRiLN/pQboeF/a/Zu953RwlEOgFt5hz2IQ/j7QSM4J42UjS0ChYHW
	 e/YawfZj9Fs669UIYWasvmNi7ZujdLnqCXNz3mUd9X7gWZJm+hSM6qjopKoFbo5Sc6M6G
	 v5ZvK2nW9oucPZt04AWjMRVF/97K2GQDO+YqZP/rvd1aYK+6nc0UEo633qXkCsVjVYQQH
	 dWGcVrl0WH2/FjjbFXBsQ/+kwQYKnxrJXTMeNg0K20/hQKq4Caim3S2mrMMnCr5j7OJ9s
	 Ucdf+3X59GYVJU0WcZjKgbXn85AI1+j9jp5j9htVBGjOqOCP+vZu/1PyLnrTMde7STA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795541258;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Content-Type:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bXpFjJlRXy7Zrcg3Sg+xpZ5Sw8zIftOFABCJr3x4TMs=;
	b=W6bpDyc+P807iC+kK9ALIC03WRL7xjEfzr1KMztubFxKlo8lEfzG1wN4VV+oEt2+z4ek
	 /R+K8rEk4TDo5TsT8hlhUBt6ChWr5cm18Nmn9a+FdHSvcX7nleKwelsIVCi4jHmRXaynf
	 zxdoVLd43tCY/sE98F95Q7Rpsk7MVfe5nTkDKcvwJj74JCdfIMZaVLoER9WzxG1Etr3F7
	 jUPqYGrQZswbnWNTPqa3MLg4WEa6o12pqZKTjrnoe56NsYcIamzQKNXVGiHmIgqkxsY8U
	 QwuHiSJ2O6O54ZnpaOOGvIFh3Fageb/m1uCGf2HcWF6/R2E0oBctSFvBl2K+Jw5Cf8Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J6ENnQX9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ib1jASb0;
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5DE221F000D2
	for <linux-firmware@kernel.org>; Tue, 24 Nov 2026 17:27:30 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J6ENnQX9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ib1jASb0
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 5DE221F000D2
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AOHPNgf981517
	for <linux-firmware@kernel.org>; Tue, 24 Nov 2026 17:27:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=bXpFjJlRXy7Zrcg3Sg+xpZ5S
	w8zIftOFABCJr3x4TMs=; b=J6ENnQX9RTwXj0OK+Z6eifw36MYMxdvNUl9zttEX
	vrz15kSu7crTNRHLi+ZVy5DjXAgjIEpCdTGOtKYupEHO3rpchgnfjQJaPRa6iEfM
	KDgEid9//F/Jz+cXosDJKTMYH9THa5wjUcKwxjHCFyqnmTN7ANjWp/54ciQaB8XW
	crQb1MgspIQ1xz534yLlMnhMygyAQ72fRyWZgnNeAbq0OaHx4DbnNmS22oxqF6t1
	WbWrsrlNpjok18YtR13p9GG/nguuZXee6pwtrU7rAXJvI7IVDN0abmAn9A+UY6gn
	Li7ON+yY5TuocHd0a4TK26R86RUySDV+16PM8MDxrzCqIQ==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com [74.125.224.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j5eyd8095-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-firmware@kernel.org>; Tue, 24 Nov 2026 17:27:28 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-67be24704b9so2861609d50.1
        for <linux-firmware@kernel.org>; Tue, 24 Nov 2026 09:27:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795541247; x=1796146047; darn=kernel.org;
        h=in-reply-to:from:content-language:references:cc:to:subject
         :user-agent:mime-version:date:message-id:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bXpFjJlRXy7Zrcg3Sg+xpZ5Sw8zIftOFABCJr3x4TMs=;
        b=ib1jASb0BNCExStT6iQ3KJ0qtfWKXUohL6P4glUeI1EN/C93VRtYFR1CN1/J98CZmK
         ZCC/bwzprrVm2XrUrMrjeT/w9fhfJ6mGqugJORrPw/Z1Lb7DZGvlLkxeffzB6Gf6CNUr
         e0R4M1YsjK61KZdv/2Q0GX7XrwjN+loOZ2xfEYOU8PpBLRIUfCF57ivNWWXutXyYNgN0
         mVUqBfRpDrzTC5KiwS4KHGleO7hmQEUsShh3wy6bXzzRF8XMGqRX8tdCa5Hp5A4prop7
         4rZT0Kf37IZyFTQ0Xzelc6zNG1sjWx1wV2gyAboaOgJd4MNDXWj1TVoblvzIoDi+l262
         VGuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795541247; x=1796146047;
        h=in-reply-to:from:content-language:references:cc:to:subject
         :user-agent:mime-version:date:message-id:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bXpFjJlRXy7Zrcg3Sg+xpZ5Sw8zIftOFABCJr3x4TMs=;
        b=qw2Ay1FII/o38s23GljB1JtZzTPcSNQJCnoJJA7zbVpBLIZbEx++wZN8mJUaIiOB7K
         nxM4mTVfUbml96iLh/F/aZsf6bm/lplQTPVhSDNF553rZtchDVQ2aECpKe7yt574eF8S
         ru1AIH6zLO4uaSEdObUd6I2d5uLti8tUm2YSjRBtrlgqwsq7qUkCQexgXq8k2+IADtiN
         9BNC8Y2iuNRCybqWKeyUOzPIi9xDZ2wrJgrK2dhgdgeWDz1FZboERQ5gVRfOfsV35H1n
         Gxao34lXnH/Xu64D8pwpzk1oqpDek3HKNaazuMKCX/YQSCzfnzLVIzpt5V1kqYgZnfzF
         uBVg==
X-Gm-Message-State: APuU4Z8wtP60FRLcCrwOXzz+H0vab/2uSdjyQhjS4DdgsF1DSzSN+kCm
	IhOd7UDnkcfAeB1kklWN4Py9+Hh90ASrXQsahHC+VQRZnXERw96GDbFOeizE6PY7Qt/vWdFebQy
	gDU1rKQCysbf3/3vCexcit8EJ+sU4Pj1Chzh8AXP32ceV48MveaeThQ32eofeLz8=
X-Gm-Gg: AZFdTZewoKATAaNbAyOarpA7Iwq79fpp4SQkX/LW1eZDpULH5Ta2dFnME8USHBLWjWJ
	TaQ2Fp7SEovwAv/pk3CCu4G0zMiSmc5FjFerEcO7oP7tL9Z9KkR23uNsgQX0rRH54g5GD/eCa0/
	iKqzniDrL6OCX7lG2WyX78MQZPerGQE2I+iNH/D9AePEUeQW3shPGyQFQoKpzvvT8zO0XIkvqBy
	FxvvcyH7ld8dtlzTwAe2QUaM4tNS6vCzVYtOO6Z6Tbt8BwxClYYXNFEIlFbO0JoC1054UKBLx/S
	sJNtlJ44E4084Q5Teqse+BVsKgJOLePYnOo/9Uej6xJU1/lztmQ36cEfjGdj88cnS9CrLqArDMf
	ui2ISvkatFHeL68aAsDhJANHgG7QmB3vkwqlekGCta+L2d/qz0NNVNAW0Iy3+UNYK2l0vpeN2cy
	07f40=
X-Received: by 2002:a05:690e:bc5:b0:679:a898:7d8c with SMTP id 956f58d0204a3-67df440b78fmr5091087d50.28.1795541247376;
        Tue, 24 Nov 2026 09:27:27 -0800 (PST)
X-Received: by 2002:a05:690e:bc5:b0:679:a898:7d8c with SMTP id 956f58d0204a3-67df440b78fmr5091075d50.28.1795541246728;
        Tue, 24 Nov 2026 09:27:26 -0800 (PST)
Received: from [192.168.1.7] ([106.222.234.217])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df337bfd7sm7574195d50.15.2026.11.24.09.27.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 24 Nov 2026 09:27:26 -0800 (PST)
Content-Type: multipart/alternative;
 boundary="------------ns4QdHJPKAZ7OEi1PGpMw1at"
Message-ID: <763d6b64-9f92-4247-8557-5cac348868e4@oss.qualcomm.com>
Date: Tue, 24 Nov 2026 22:57:22 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: qcom: update ADSP1 firmware for nord platform
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-firmware@kernel.org
References: <9e1ae31b-73c5-43c6-b7c9-d242c050eef8@oss.qualcomm.com>
 <CAO9ioeVeKpaGWPX=BHk0-HhnKqQc_Cd+Pnd9oWnpxHggOAcksw@mail.gmail.com>
Content-Language: en-US
From: Saddam Patan <saddam.patan@oss.qualcomm.com>
In-Reply-To: <CAO9ioeVeKpaGWPX=BHk0-HhnKqQc_Cd+Pnd9oWnpxHggOAcksw@mail.gmail.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI0MDA2OCBTYWx0ZWRfXyFfwOPbm2KBD
 iM2RMKNvMIaHTBli4EVDd0J/FdpM9QYs0laEYPG4rZb3SwU9qiE46sq9WVzCvOMDNwkxCMupTve
 slF4Bvi0fjF4wTv52kc9HK79xF/ZkXI=
X-Proofpoint-ORIG-GUID: aCHMdTEkg99JfJlTaFSOu2xcirhwAjjd
X-Proofpoint-GUID: aCHMdTEkg99JfJlTaFSOu2xcirhwAjjd
X-Authority-Analysis: v=2.4 cv=GIGdgeNK c=1 sm=1 tr=0 ts=6b05c900 cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=+RwMJem1DFZbx0XqqJMycA==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=r77TgQKjGQsHNAKrUKIA:9
 a=qC_FGOx9AAAA:8 a=EUspDBNiAAAA:8 a=hCR5OCUfROft6wK-VP0A:9 a=QEXdDO2ut3YA:10
 a=pGLkceISAAAA:8 a=raaqjnPfXdCcV8nIVHgA:9 a=HDvJqE1JBC9AK_93:21
 a=_W_S_7VecoQA:10 a=lqcHg5cX4UMA:10 a=uujmmnXaIg8lM0-o0HFK:22
 a=fsdK_YakeE02zTmptMdW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI0MDA2OCBTYWx0ZWRfX8EJk+m1SOBcQ
 fl0HvVP7sOe5ejyfFGsxV5+bVO3NJDu3ThjwWlNmyIUN6qk5INz6l6zf7QYLADYlxcykS1n+SDR
 SjEbrZJJF6FI7e6eNvzB7i7u25oI/gfNPqqCXQjL2pc5XJc64WsgAy2kxVkHFjbXlEqZNozCKot
 XZv1/CafnPvRNOJjAzTnHvNFSRUOTQxAdCPNm0jIn7CSeYsSvT4c6VYu65NWzb54bx1UdXBQcA1
 X3qXNywkO2kBw/ooaZYiwyvfpVInxQjpe7k91zwqSJQ6Laxe7oa7i1hVWMpFTJ+2OV3osA9nOqH
 3NNhyWJYE57dxTBVNRkkDRQfZTToKGDQxnaqGAm3gRqMXgfBOSh9YD2Qtn1mA7ZXwWjNCF/ZGIP
 rBmVKz6uktcL2+76MHikHyLsb64DpWL3DHkHIBuy41xs0B+Xr7WqQPaEvHoNT3i72Ek/20DerYM
 oDh1K2/4uAYtCo0z5Kg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-24_04,2026-11-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015
 spamscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611240068
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_PULL_REQUEST,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is a multi-part message in MIME format.
--------------ns4QdHJPKAZ7OEi1PGpMw1at
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 11/24/2026 9:28 PM, Dmitry Baryshkov wrote:
> On Tue, 24 Nov 2026 at 14:43, Saddam Patan
> <saddam.patan@oss.qualcomm.com> wrote:
>> The following changes since commit 9a364ea424155016663bfddcb37a64af4a1fb927:
>>
>>     Merge branch 'clo/dsp-fw-shikracdsp' into 'main' (2026-11-23 17:35:10
>> +0000)
>>
>> are available in the Git repository at:
>>
>>     https://git.codelinaro.org/clo/linux-kernel/linux-firmware.git
>> dsp-fw-nordadsp132crm
>>
>> for you to fetch changes up to ff57e126410d68ec1ec107f3fc14dc361184973c:
>>
>>     qcom: update ADSP1 firmware for nord platform (2026-11-24 18:08:26 +0530)
>>
>> ----------------------------------------------------------------
>> Saddam Patan (1):
>>         qcom: update ADSP1 firmware for nord platform
>>
>>    qcom/nord/adsp1.mbn     | Bin 3470272 -> 3486656 bytes
>>    qcom/nord/adsp1_dtb.mbn | Bin 73728 -> 73728 bytes
> Missing WHENCE file update.

WHENCE file has already been updated as part of the |adsp.mbn| commit

--------------ns4QdHJPKAZ7OEi1PGpMw1at
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 7bit

<!DOCTYPE html>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
  </head>
  <body>
    <p><br>
    </p>
    <div class="moz-cite-prefix">On 11/24/2026 9:28 PM, Dmitry Baryshkov
      wrote:<br>
    </div>
    <blockquote type="cite"
cite="mid:CAO9ioeVeKpaGWPX=BHk0-HhnKqQc_Cd+Pnd9oWnpxHggOAcksw@mail.gmail.com">
      <pre wrap="" class="moz-quote-pre">On Tue, 24 Nov 2026 at 14:43, Saddam Patan
<a class="moz-txt-link-rfc2396E" href="mailto:saddam.patan@oss.qualcomm.com">&lt;saddam.patan@oss.qualcomm.com&gt;</a> wrote:
</pre>
      <blockquote type="cite">
        <pre wrap="" class="moz-quote-pre">
The following changes since commit 9a364ea424155016663bfddcb37a64af4a1fb927:

   Merge branch 'clo/dsp-fw-shikracdsp' into 'main' (2026-11-23 17:35:10
+0000)

are available in the Git repository at:

   <a class="moz-txt-link-freetext" href="https://git.codelinaro.org/clo/linux-kernel/linux-firmware.git">https://git.codelinaro.org/clo/linux-kernel/linux-firmware.git</a>
dsp-fw-nordadsp132crm

for you to fetch changes up to ff57e126410d68ec1ec107f3fc14dc361184973c:

   qcom: update ADSP1 firmware for nord platform (2026-11-24 18:08:26 +0530)

----------------------------------------------------------------
Saddam Patan (1):
       qcom: update ADSP1 firmware for nord platform

  qcom/nord/adsp1.mbn     | Bin 3470272 -&gt; 3486656 bytes
  qcom/nord/adsp1_dtb.mbn | Bin 73728 -&gt; 73728 bytes
</pre>
      </blockquote>
      <pre wrap="" class="moz-quote-pre">
Missing WHENCE file update.</pre>
    </blockquote>
    <p>
      <style>a {
    text-decoration: none;
    color: #464feb;
}tr th, tr td {
    border: 1px solid #e6e6e6;
}tr th {
    background-color: #f5f5f5;
}</style>
      <div
style="font-family:'Segoe UI';font-size:14px;font-style:normal;font-weight:400;line-height:20px">WHENCE
        file has already been updated as part of the <code>adsp.mbn</code>
        commit</div>
    </p>
  </body>
</html>

--------------ns4QdHJPKAZ7OEi1PGpMw1at--
