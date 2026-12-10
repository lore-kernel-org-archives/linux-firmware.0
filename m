Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37269606A329
	for <linux-firmware@archiver.kernel.org>; Thu, 10 Dec 2026 06:49:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HmgHbNn5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N/QRIsB9
Received: by smtp.kernel.org (Postfix)
	id 299851F00A13; Thu, 10 Dec 2026 06:49:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796885348;
	b=3BXkpPX75dZUydmXfl2ETrMNzj+vanjYprS2eAPFXyWnzNkx+RUKjOeEomZ6T5VdFTA5
	 Cj1HvBSBtfBZ3AGEkGxDgPYhlIwcuCA1SMaFoxLZ3IuYThiWgzLmCf6OXxu17eYZVW9K5
	 xzWyaz2/VRu2/ow2RhVYruMcZGx8f1C6fIqTWXoCvXDXcGFxfP1za3apaV9bwQ2XVSGte
	 axsGFX6sEcropSGZZNakwItVW9JghEWmM5m1X3v9arF9AMx2chXszRgXMTr2x/Rn09GIW
	 eh0eMO7s8iE2JiY+fzTVBvZ8E9rfg81iWzbwm8jIebhPyrc1hF4azp6cODICDpK6vYw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796885348;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hQjJBMoCyi5LR2uiqYm4rDtlFZn/Q3LPxzwwzhEvdpA=;
	b=f6ebZ8t4YfKUwS6diH+nppQlP7BWe5aTtS+JfuSmmalXhn2U6QdwZCAXOz3pfjqOn9bG
	 ZY7agTiDIMsagF8hWo1+teic2zt+aZbqvhoxkmeLWsjurRiR8bWsEeecXvPwtbKB75fRO
	 LwFhEWVCDStBOpOvvymv01DZJzWVaJDq3Quw45VYe2WHf8Vkr+8aChSSwQN+Ffl/lIBjL
	 9eY+KGMcAQvB3FVhGbe6i7tqLaBZhdO69qYcp0jsBKPtDqARHuL4KAV+yFjrXSa6ybIGI
	 BhCmQcsDjS06Axx+7eRQMwF1ahwcl5R98VOSNZ9hZME3nWCPMjZ+rzBndT7iKbte3/Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HmgHbNn5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="N/QRIsB9";
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0526B1F0092B
	for <linux-firmware@kernel.org>; Thu, 10 Dec 2026 06:49:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HmgHbNn5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N/QRIsB9
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 0526B1F0092B
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA0HAS13135513
	for <linux-firmware@kernel.org>; Thu, 10 Dec 2026 06:49:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hQjJBMoCyi5LR2uiqYm4rDtlFZn/Q3LPxzwwzhEvdpA=; b=HmgHbNn5zFpneJlo
	sbrAj+UrrovpB6xxJrTLxQsmWgTfo2C1YuTv64SlH3M61aT0pASIFi9t2yey6Nnf
	hMjyHhJ/gFJsEd7fBPJhrEfNx629FU6qNWlT/B2kCO7JzABWRVETw69RJhpoXVmP
	IkqgsN51mif2xflAuTI0UBSNjF58qe9JJt5iGZqOfxD6j4tyQRd+BJTbiM0zxASb
	1YFSBrnHBHnUZVlYPXfsPKo65SJII5txooVcoOzvVbZXlF7JBR4u2shF4S4jlwvB
	kT2Q7lyoEi3yRJ7QAIhusuGAj8RHJao7TyqAkIdJphCHNgfUX5vAOi2hKhaXstfj
	5+vFqA==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb522uey-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-firmware@kernel.org>; Thu, 10 Dec 2026 06:49:05 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5f5190fso1848059c88.1
        for <linux-firmware@kernel.org>; Wed, 09 Dec 2026 22:49:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796885344; x=1797490144; darn=kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hQjJBMoCyi5LR2uiqYm4rDtlFZn/Q3LPxzwwzhEvdpA=;
        b=N/QRIsB94g102CQqYWQy/IXHLjoBRt0x8lNRPkFSOQR5QdOCRPmyUGiaMwc2WmMmYw
         NZR6cG0FTve+rFCDbKppqF/KlR0My4SBJLDWrZuNk4o4bwy6esmYxMSMmpo/vb2G5Z7R
         eE3bLQrlhWw30DYAIJWn4rRl7kbVa7KWfDTQS/Nnu/n5R9CnFXR2xYeIsTEUMSBsYQhw
         s6UTBddeTSMQx50k9lc9D5odltw04YlT3QIdMk78dAQBIsrQV8NCFGzgKuDiGy8zBus4
         nhG7RYvytMLAlm2uyCbTfUikxpC/WUTOgXmvgsJLmb1xNKBwZD5ojsMDhgsGsBxC7C9J
         2aqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796885344; x=1797490144;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hQjJBMoCyi5LR2uiqYm4rDtlFZn/Q3LPxzwwzhEvdpA=;
        b=Y8+MINefgxy4AIWv9eI97QrV2MWgxNPE1zGf6pB1+5EvujWP6oN8fjbU7md/+ptoPl
         0K0jA+0kO6yrF1yXVnF9Hys1bVNxfVBNQDxtbmzLgpPFVOgpjIf6aUqBvm64XJtiwmKz
         Fc1P5BLsU035LiIXXInKW/vYBAg5Y1ksXE6XSixsUddZDDLQQrRsYveruAupq8s4dMs/
         VvR5mCc6Bo/yzDb+HeEzJjMZOcHIATe1Z0ZoCRLii3en5SoTtX8zrwako7YO22hpI75v
         +o4gTLEtpuX6MDjzfhfbxIb1seMTl6LctxOvCYeW1bDVo0YcM9k2b3OWUeCHNBeAzY8U
         M1Kg==
X-Gm-Message-State: APuU4Z9yJwIh4p0Aj6NEeobM146wkJ7J7Ld0rFrIvAznjbSa83cLsBem
	yb/G+mUV/fFjpcca2C81TTaeFyHLQZA7WLcQ+6RHirwk+ueDFk1oOTgyzCX6YeGQJSHexEQyEYZ
	BnqHfLMjPesuKl4BLgvi4pTjYwojj6r9sJ7YeXAZ8yd5n2lmd9+HITlIEx6l9ZiZXN0EDzic=
X-Gm-Gg: AZFdTZd+D8QBNW0Ms0zEajCpzqah+9miq7Eb5Iuq+WyFYUrRjJ3dnic1Uq6bCocuJBk
	bVZhvu1teSbjENiyybI10SBiHnDZ7TSak1ZBDEZCvadPy/PeHmYzmztTL1ZVyLLtKK2bge5+wNB
	qa8pktZMu/5136SJKM5X/Yo7nuILbI6M7KrChAMLQ/rMIosdmd0I1mBsApuhGysiPc9KcYFEuX3
	jbulL5qu2j7C4QPmbpxNiG++y5Q9UQBdZVmeZg1FQNEwU5Mi52LKfXRegljhwVn14Rf2PExBeEI
	PJdUMijjGJlFDT+5iEoLePI3hSNxTgQagspps6EkO2/dS56n3GuVPh8+gPMDbfBsPTPT+ZetqEy
	U91pgP1mLM7lGxNA5RU+BkGtHjR6+TG1eJtClPei/mdYF4t79yh5794uYD1HawRfNeAzfQI7/4q
	ozYd88c7LuAgMsXnVX7cTVBAHjoznOWmIoqlJFRT3mEzMl8oKl66d+Xuc=
X-Received: by 2002:a05:7022:b19c:20b0:1ac:1022:b60c with SMTP id a92af1059eb24-1b5fe6fbd9fmr3764346c88.1.1796885344054;
        Wed, 09 Dec 2026 22:49:04 -0800 (PST)
X-Received: by 2002:a05:7022:b19c:20b0:1ac:1022:b60c with SMTP id a92af1059eb24-1b5fe6fbd9fmr3764330c88.1.1796885343230;
        Wed, 09 Dec 2026 22:49:03 -0800 (PST)
Received: from craign2-mac.qualcomm.com (115-186-230-35.ip4.superloop.au. [115.186.230.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe684a79sm14070950c88.9.2026.12.09.22.49.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 22:49:02 -0800 (PST)
From: Craig Northway <craig.northway@oss.qualcomm.com>
To: linux-firmware@kernel.org
Cc: Craig Northway <craig.northway@oss.qualcomm.com>,
        Nageswara Rao Bobba <nbobba@qti.qualcomm.com>
Subject: [PATCH 1/1] qcom: relicense selected firmware under LICENSE.qcom-3
Date: Thu, 10 Dec 2026 16:48:07 +1000
Message-ID: <20261210064809.74565-2-craig.northway@oss.qualcomm.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261210064809.74565-1-craig.northway@oss.qualcomm.com>
References: <20261210064809.74565-1-craig.northway@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: LEz00CKx_3BwnRbywNXsPQiLxMXHxCgn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyNiBTYWx0ZWRfX8Hi97nfdkMnG
 nP1B39pcAU1MbpvJc12dqEC8BH85qJodY0wI60UbLTDQu4zMIKL0miDi2YtcQ5MJQkjbSdo5BS3
 qZ9d2VlVycABmhfn2fE2vG04dOqwDDu/KagP5smyeQ6PrcZI1lS+ykJoVDmrksKHYmclMF1RMNQ
 ffcJWMgp8MOzeydzksn0pC+4BXJNrYVn19J6dkmcGTqS/MEXXerkco+hPYhxUfrTrP6D6Mz87YX
 I3bmi+4HtoOlFsigmhYDID33/nAFqWEcIajF7s3CgbuHSrb5Q+IY8Dbu4hnWgudBj/FCYvwQuLy
 eFKf0G3jzZx1lyudUnHxCcCMRNp9LJlVlB13ttpJMW/jbZeqJwvtA5bjRUB5KFq+KgXf2ZkbfeC
 wGlFvFQS0NrN94OpA/B4ffJ2SVOe4T+Tj7jSuSwO0QEYHreLt7gN+FqvXf36/EWnn4szuAWVUqo
 ufIGdSyW0q0GYMQcGGg==
X-Proofpoint-ORIG-GUID: LEz00CKx_3BwnRbywNXsPQiLxMXHxCgn
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b1a4b61 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=vA0DZ1iWZmrIdGNIs4rG7w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=LG5T7v2SAAAA:8 a=nFWYgD_rHuCI6Le0FlkA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyNiBTYWx0ZWRfX2GcWayETm1kf
 njiWpsY+Acwif5LCGPWd6+21EKzb+HjnLqJAAiS9FdIs8F8lZO6UZhoUA0/Ww/sxPwf0/ucR7R4
 u54X5Mh/x3C0+Yj1mN6Oco1hqnDDAzk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100026
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add LICENSE.qcom-3 with the updated Qualcomm firmware redistribution terms.

Relicense selected firmware targeting qcs6490, qcs615, qcs8300,
sa8775p, glymur, hawi, kaanapali, eliza, x1e80100, shikra, and
nord, plus selected shared Adreno, Venus, Iris/VPU, USB4 router,
QCM6490 DSP/QUP, and QCA6698 Bluetooth firmware.

File and RawFile entries transition for the selected directories; Links
transition only when both their path and resolved target are selected.
This covers Qualcomm/Quic-associated entries and selected submissions
from Dmitry Baryshkov required for target coverage.

This relicenses 194 manifest entries: 128 File, 43 RawFile, and 23
Link entries. Mixed WHENCE sections are split only where needed, so
all other firmware remains under its existing license, including
remaining LICENSE.qcom-2 entries.

No firmware payload is modified. Copies distributed under the former
licenses remain subject to, and may continue to be distributed under,
those terms.

Validation: make check passed.

Co-authored-by: GPT-5 Codex <noreply@openai.com>
Signed-off-by: Craig Northway <craig.northway@oss.qualcomm.com>
---
 LICENSES/LICENSE.qcom-3 |  36 ++++++++++
 WHENCE                  | 148 ++++++++++++++++++++++++----------------
 2 files changed, 127 insertions(+), 57 deletions(-)
 create mode 100644 LICENSES/LICENSE.qcom-3

diff --git a/LICENSES/LICENSE.qcom-3 b/LICENSES/LICENSE.qcom-3
new file mode 100644
index 00000000..cb3d7dd3
--- /dev/null
+++ b/LICENSES/LICENSE.qcom-3
@@ -0,0 +1,36 @@
+Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+
+Redistribution. Redistribution and use in binary form, without modification,
+are permitted, conditioned upon the following terms being met:
+
+•	Redistributions must reproduce the above copyright notice and the terms of
+  this license in the documentation and/or other materials provided with the
+  distribution.
+
+•	Neither the name of Qualcomm Technologies, Inc. nor the names of its
+  suppliers may be used to endorse or promote products derived from this
+  software without specific prior written permission.
+
+•	This software may not be reverse engineered, decompiled, disassembled, or
+  used to train or fine-tune any artificial intelligence or machine-learning
+  model.
+
+Limited patent license.  Subject to compliance with the terms herein,
+Qualcomm Technologies, Inc. conditionally grants to you a world-wide,
+royalty-free, non-exclusive license under patents it owns or controls that are
+substantially embodied in the software, to make, have made, use, import, offer
+to sell, and sell  this software, solely for use in conjunction with a Qualcomm
+Technologies, Inc. chipset. The patent license shall not apply to the use of
+this software in combination with any other product or software, and no
+hardware per se is licensed hereunder.
+
+DISCLAIMER. THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS
+"AS IS" AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO,
+THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE
+ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT OWNER OR CONTRIBUTORS BE LIABLE
+FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL
+DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR
+SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER
+CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY,
+OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE
+OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
diff --git a/WHENCE b/WHENCE
index 4c8896b5..586b1761 100644
--- a/WHENCE
+++ b/WHENCE
@@ -5538,8 +5538,8 @@ File: qca/QCA6698/hpnv21.b206
 File: qca/QCA6698/hpnv21.b207
 File: qca/QCA6698/hpnv21.bin
 
-Licence: Redistributable. See LICENSE.qcom and NOTICE.qca for details
-SPDX-License-Identifier: LicenseRef-LICENSE.qcom
+Licence: Redistributable. See LICENSE.qcom-3 and NOTICE.qca for details
+SPDX-License-Identifier: LicenseRef-LICENSE.qcom-3
 
 -------------------------------------------------------------------------
 
@@ -7157,6 +7157,14 @@ Link: qcom/venus-5.2/venus.mdt -> venus.mbn
 
 Version: VIDEO.VE.5.2-00023-PROD-2
 
+File: qcom/vpu/vpu20_p1.mbn
+Link: qcom/vpu-2.0/venus.mbn -> ../vpu/vpu20_p1.mbn
+
+Version: VIDEO.VPU.2.0-00055-PROD-1
+
+Licence: Redistributable. See LICENSE.qcom and NOTICE.qcom for details
+SPDX-License-Identifier: LicenseRef-LICENSE.qcom
+
 File: qcom/venus-5.4/venus.mbn
 Link: qcom/venus-5.4/venus.mdt -> venus.mbn
 
@@ -7166,19 +7174,14 @@ File: qcom/venus-6.0/venus.mbn
 
 Version: VIDEO.VE.6.0-00055-PROD-1
 
-File: qcom/vpu/vpu20_p1.mbn
-Link: qcom/vpu-2.0/venus.mbn -> ../vpu/vpu20_p1.mbn
-
-Version: VIDEO.VPU.2.0-00055-PROD-1
-
 File: qcom/vpu/vpu20_p4.mbn
 Link: qcom/vpu-1.0/venus.mbn -> ../vpu/vpu20_p4.mbn
 Link: qcom/vpu-1.0/venus.mdt -> ../vpu/vpu20_p4.mbn
 
 Version: VIDEO.VPU.1.0-00119
 
-Licence: Redistributable. See LICENSE.qcom and NOTICE.qcom for details
-SPDX-License-Identifier: LicenseRef-LICENSE.qcom
+Licence: Redistributable. See LICENSE.qcom-3 and NOTICE.qcom for details
+SPDX-License-Identifier: LicenseRef-LICENSE.qcom-3
 
 Binary files supplied originally from
 https://developer.qualcomm.com/hardware/dragonboard-410c/tools
@@ -7200,10 +7203,6 @@ Link: qcom/vpu/vpu20_p1_gen2.mbn -> vpu20_p1_gen2_s6.mbn
 
 Version: VIDEO.VPU.3.4-0059
 
-File: qcom/vpu/vpu20_p4_gen2_s6.mbn
-
-Version: video-firmware.2.4.2-39cc47c1d64195c749014787e6ab938cc34a4071
-
 File: qcom/vpu/vpu20_p4_sm8450_s7.mbn
 
 Version: VIDEO.VPU.2.4-0096
@@ -7251,6 +7250,13 @@ File: qcom/vpu/vpu50_p2_s8.mbn
 
 Version: VIDEO.VPU.5.0-0039
 
+Licence: Redistributable. See LICENSE.qcom-3 and NOTICE.qcom for details
+SPDX-License-Identifier: LicenseRef-LICENSE.qcom-3
+
+File: qcom/vpu/vpu20_p4_gen2_s6.mbn
+
+Version: video-firmware.2.4.2-39cc47c1d64195c749014787e6ab938cc34a4071
+
 Licence: Redistributable. See LICENSE.qcom and NOTICE.qcom for details
 SPDX-License-Identifier: LicenseRef-LICENSE.qcom
 
@@ -7272,8 +7278,6 @@ Driver: adreno - Qualcomm Adreno GPU firmware
 
 File: qcom/leia_pfp_470.fw
 File: qcom/leia_pm4_470.fw
-File: qcom/a225_pfp.fw
-File: qcom/a225_pm4.fw
 File: qcom/a300_pfp.fw
 Link: a300_pfp.fw -> qcom/a300_pfp.fw
 File: qcom/a300_pm4.fw
@@ -7292,27 +7296,13 @@ Version: v0.09
 Link: qcom/a530_zap.mdt -> apq8096/a530_zap.mbn
 File: qcom/qrb4210/a610_zap.mbn
 Version: v0.20
-File: qcom/qcs615/a612_zap.mbn
-Version: v0.21
-File: qcom/a612_rgmu.bin
-Version: v2.11
-File: qcom/a623_gmu.bin
-Version: v3.06.01
-File: qcom/qcs8300/a623_zap.mbn
-Version: v0.12
 File: qcom/a630_gmu.bin
 File: qcom/a630_sqe.fw
 Version: v2.07
 File: qcom/sdm845/a630_zap.mbn
 Version: v0.19
-File: qcom/a640_gmu.bin
-Version: v1.05
-File: qcom/sm8150/a640_zap.mbn
-Version: v0.20
 File: qcom/a650_gmu.bin
 Version: v2.1.8
-File: qcom/a650_sqe.fw
-Version: v1.12
 File: qcom/sm8250/a650_zap.mbn
 Version: v0.10
 File: qcom/a660_gmu.bin
@@ -7325,12 +7315,36 @@ Link: qcom/qcs6490/a660_zap.mbn -> ../qcm6490/a660_zap.mbn
 Link: qcom/sm8350/a660_zap.mbn -> ../qcm6490/a660_zap.mbn
 File: qcom/a663_gmu.bin
 Version: v3.05.01
+File: qcom/qcm2290/a702_zap.mbn
+Version: v0.05
+File: qcom/gen70500_gmu.bin
+Version: v4.03.11
+File: qcom/gen70500_sqe.fw
+Version: v1.62
+
+Licence: Redistributable. See LICENSE.qcom and NOTICE.qcom for details
+SPDX-License-Identifier: LicenseRef-LICENSE.qcom
+
+File: qcom/a225_pfp.fw
+File: qcom/a225_pm4.fw
+File: qcom/qcs615/a612_zap.mbn
+Version: v0.21
+File: qcom/a612_rgmu.bin
+Version: v2.11
+File: qcom/a623_gmu.bin
+Version: v3.06.01
+File: qcom/qcs8300/a623_zap.mbn
+Version: v0.12
+File: qcom/a640_gmu.bin
+Version: v1.05
+File: qcom/sm8150/a640_zap.mbn
+Version: v0.20
+File: qcom/a650_sqe.fw
+Version: v1.12
 File: qcom/sa8775p/a663_zap.mbn
 Version: v0.09
 File: qcom/a702_sqe.fw
 Version: v0.49
-File: qcom/qcm2290/a702_zap.mbn
-Version: v0.05
 File: qcom/shikra/a704_zap.mbn
 Version: v0.05
 File: qcom/a730_sqe.fw
@@ -7345,10 +7359,6 @@ File: qcom/gmu_gen70200.bin
 Version: v4.01.09
 File: qcom/sm8550/a740_zap.mbn
 Version: v0.11
-File: qcom/gen70500_gmu.bin
-Version: v4.03.11
-File: qcom/gen70500_sqe.fw
-Version: v1.62
 File: qcom/x1e80100/gen70500_zap.mbn
 Version: v0.15
 Link: qcom/x1e80100/Thundercomm/DEVKIT/qcdxkmsuc8380.mbn -> ../../gen70500_zap.mbn
@@ -7420,8 +7430,8 @@ Version: v0.05
 Link: qcom/gen81400_gmu.bin -> gen81100_gmu.bin
 Link: qcom/maili/gen81400_zap.mbn -> ../hawi/gen81100_zap.mbn
 
-Licence: Redistributable. See LICENSE.qcom and NOTICE.qcom for details
-SPDX-License-Identifier: LicenseRef-LICENSE.qcom
+Licence: Redistributable. See LICENSE.qcom-3 and NOTICE.qcom for details
+SPDX-License-Identifier: LicenseRef-LICENSE.qcom-3
 
 Binary files supplied originally from
 https://developer.qualcomm.com/hardware/dragonboard-410c/tools
@@ -7487,24 +7497,18 @@ RawFile: qcom/qcm2290/modemr.jsn
 RawFile: qcom/qcm2290/modemuw.jsn
 
 # qcom/qcm6490
-File: qcom/qcm6490/adsp.mbn
-Version: ADSP.HT.5.5.c8-00256.2-KODIAK-1
 RawFile: qcom/qcm6490/adspr.jsn
 RawFile: qcom/qcm6490/adsps.jsn
 RawFile: qcom/qcm6490/adspua.jsn
 RawFile: qcom/qcm6490/battmgr.jsn
-File: qcom/qcm6490/cdsp.mbn
-Version: CDSP.HT.2.5.c3-00134-KODIAK-1
 RawFile: qcom/qcm6490/cdspr.jsn
 File: qcom/qcm6490/ipa_fws.mbn
 
 # qcom/qcs6490
-Link: qcom/qcs6490/adsp.mbn -> ../qcm6490/adsp.mbn
 Link: qcom/qcs6490/adspr.jsn -> ../qcm6490/adspr.jsn
 Link: qcom/qcs6490/adsps.jsn -> ../qcm6490/adsps.jsn
 Link: qcom/qcs6490/adspua.jsn -> ../qcm6490/adspua.jsn
 Link: qcom/qcs6490/battmgr.jsn -> ../qcm6490/battmgr.jsn
-Link: qcom/qcs6490/cdsp.mbn -> ../qcm6490/cdsp.mbn
 Link: qcom/qcs6490/cdspr.jsn -> ../qcm6490/cdspr.jsn
 File: qcom/qcs6490/radxa/dragon-q6a/adsp.mbn
 Version: ADSP.HT.5.5.c9-00028-KODIAK-2
@@ -7519,6 +7523,20 @@ RawFile: qcom/qcs6490/Thundercomm/RubikPi3/adspr.jsn
 RawFile: qcom/qcs6490/Thundercomm/RubikPi3/adsps.jsn
 RawFile: qcom/qcs6490/Thundercomm/RubikPi3/adspua.jsn
 
+Licence: Redistributable. See LICENSE.qcom and NOTICE.qcom for details
+SPDX-License-Identifier: LicenseRef-LICENSE.qcom
+
+# qcom/qcm6490 and qcom/qcs6490
+File: qcom/qcm6490/adsp.mbn
+Version: ADSP.HT.5.5.c8-00256.2-KODIAK-1
+File: qcom/qcm6490/cdsp.mbn
+Version: CDSP.HT.2.5.c3-00134-KODIAK-1
+Link: qcom/qcs6490/adsp.mbn -> ../qcm6490/adsp.mbn
+Link: qcom/qcs6490/cdsp.mbn -> ../qcm6490/cdsp.mbn
+
+Licence: Redistributable. See LICENSE.qcom-3 and NOTICE.qcom for details
+SPDX-License-Identifier: LicenseRef-LICENSE.qcom-3
+
 # qcom/qcs615
 File: qcom/qcs615/adsp.mbn
 Version: ADSP.VT.5.2.c6-00095-SM6150-8
@@ -7529,6 +7547,9 @@ File: qcom/qcs615/cdsp.mbn
 Version: CDSP.VT.2.2.c4-00019-SM6150-1
 RawFile: qcom/qcs615/cdspr.jsn
 
+Licence: Redistributable. See LICENSE.qcom-3 and NOTICE.qcom for details
+SPDX-License-Identifier: LicenseRef-LICENSE.qcom-3
+
 # qcom/qrb4210
 File: qcom/qrb4210/adsp.mbn
 Version: ADSP.VT.5.4.1.c4-00013-KAMORTA-1
@@ -7594,12 +7615,6 @@ Version: ADSP.HT.5.6.c2-00037-MAKENA-1
 File: qcom/x1e80100/LENOVO/21N1/qcvss8380.mbn
 Version: VIDEO.VPU.3.1-0085
 RawFile: qcom/x1e80100/LENOVO/21N1/adspua.jsn
-File: qcom/x1e80100/cdsp.mbn
-File: qcom/x1e80100/cdsp_dtb.mbn
-Version: CDSP.HT.2.9.c1-00094-HAMOA-1
-Link: qcom/x1e80100/Thundercomm/DEVKIT/qccdsp8380.mbn -> ../../cdsp.mbn
-Link: qcom/x1e80100/Thundercomm/DEVKIT/cdsp_dtbs.elf -> ../../cdsp_dtb.mbn
-RawFile: qcom/x1e80100/cdspr.jsn
 File: qcom/x1e80100/LENOVO/21N1/qcadsp8380.mbn
 Version: ADSP.HT.5.9.c7-00004-HAMOA-1
 File: qcom/x1e80100/LENOVO/21N1/adsp_dtbs.elf
@@ -7691,6 +7706,9 @@ File: qcom/kaanapali/soccp_dtb.mbn
 Version: SOCCP.FW.2.1-00204-KAANAPALI_SOCCP_PACK-1
 RawFile: qcom/kaanapali/soccpr.jsn
 
+Licence: Redistributable. See LICENSE.qcom-3 and NOTICE.qcom for details
+SPDX-License-Identifier: LicenseRef-LICENSE.qcom-3
+
 # qcom/maili
 File: qcom/maili/adsp.mbn
 File: qcom/maili/adsp_dtb.mbn
@@ -7700,6 +7718,9 @@ RawFile: qcom/maili/adsps.jsn
 RawFile: qcom/maili/adspua.jsn
 RawFile: qcom/maili/adspuo.jsn
 
+Licence: Redistributable. See LICENSE.qcom-2 and NOTICE.qcom for details
+SPDX-License-Identifier: LicenseRef-LICENSE.qcom-2
+
 # qcom/qcs8300
 Link: qcom/qcs8300/adsp.mbn -> ../sa8775p/adsp.mbn
 Link: qcom/qcs8300/adspr.jsn -> ../sa8775p/adspr.jsn
@@ -7745,6 +7766,9 @@ File: qcom/nord/soccp.mbn
 Version: SOCCP.FW.2.2-00009.4-NORD_SOCCP_PACK-1
 RawFile: qcom/nord/soccpr.jsn
 
+Licence: Redistributable. See LICENSE.qcom-3 and NOTICE.qcom for details
+SPDX-License-Identifier: LicenseRef-LICENSE.qcom-3
+
 # qcom/sm8750
 File: qcom/sm8750/adsp.mbn
 File: qcom/sm8750/adsp_dtb.mbn
@@ -7758,6 +7782,9 @@ File: qcom/sm8750/cdsp_dtb.mbn
 Version: CDSP.HT.3.1-00889-PAKALA-1
 RawFile: qcom/sm8750/cdspr.jsn
 
+Licence: Redistributable. See LICENSE.qcom-2 and NOTICE.qcom for details
+SPDX-License-Identifier: LicenseRef-LICENSE.qcom-2
+
 # qcom/eliza
 File: qcom/eliza/cdsp.mbn
 File: qcom/eliza/cdsp_dtb.mbn
@@ -7780,6 +7807,12 @@ RawFile: qcom/x1e80100/adspr.jsn
 RawFile: qcom/x1e80100/adsps.jsn
 RawFile: qcom/x1e80100/adspua.jsn
 RawFile: qcom/x1e80100/battmgr.jsn
+File: qcom/x1e80100/cdsp.mbn
+File: qcom/x1e80100/cdsp_dtb.mbn
+Version: CDSP.HT.2.9.c1-00094-HAMOA-1
+Link: qcom/x1e80100/Thundercomm/DEVKIT/qccdsp8380.mbn -> ../../cdsp.mbn
+Link: qcom/x1e80100/Thundercomm/DEVKIT/cdsp_dtbs.elf -> ../../cdsp_dtb.mbn
+RawFile: qcom/x1e80100/cdspr.jsn
 
 # qcom/shikra
 File: qcom/shikra/cdsp.mbn
@@ -7792,8 +7825,8 @@ RawFile: qcom/shikra/lpaicpr.jsn
 File: qcom/shikra/cqs/qdsp6sw.mbn
 Version: MPSS.JO.4.0-00281-SHIKRA_LWG_PACK-1
 
-Licence: Redistributable. See LICENSE.qcom-2 and NOTICE.qcom for details
-SPDX-License-Identifier: LicenseRef-LICENSE.qcom-2
+Licence: Redistributable. See LICENSE.qcom-3 and NOTICE.qcom for details
+SPDX-License-Identifier: LicenseRef-LICENSE.qcom-3
 
 # Dell XPS13
 File: qcom/x1e80100/dell/xps13-9345/adsp_dtbs.elf
@@ -11911,15 +11944,16 @@ Driver: qcom-geni-se - Qualcomm QUPv3 firmware image file
 File: qcom/eliza/qupv3fw.elf
 File: qcom/sa8775p/qupv3fw.elf
 File: qcom/nord/qupv3fw.elf
-File: qcom/qcm6490/qupv3fw.elf
 File: qcom/qcs615/qupv3fw.elf
-Link: qcom/qcs6490/qupv3fw.elf -> ../qcm6490/qupv3fw.elf
 File: qcom/qcs8300/qupv3fw.elf
 File: qcom/x1e80100/qupv3fw.elf
 File: qcom/shikra/qupv3fw.elf
+File: qcom/qcm6490/qupv3fw.elf
+Link: qcom/qcs6490/qupv3fw.elf -> ../qcm6490/qupv3fw.elf
+
+License: Redistributable. See LICENSE.qcom-3 and NOTICE.qcom for details
+SPDX-License-Identifier: LicenseRef-LICENSE.qcom-3
 
-License: Redistributable. See LICENSE.qcom and NOTICE.qcom for details
-SPDX-License-Identifier: LicenseRef-LICENSE.qcom
 ---------------------------------------------------------------------------
 
 Driver: sdx61 - Qualcomm SDX61 firmware image file for Foxconn vendor
@@ -12027,8 +12061,8 @@ Version: 3.2.80
 File: qcom/x1e80100/usb4.bin
 Version: 2.2.71
 
-Licence: Redistributable. See LICENSE.qcom-2 and NOTICE.qcom-usb4 for details
-SPDX-License-Identifier: LicenseRef-LICENSE.qcom-2
+Licence: Redistributable. See LICENSE.qcom-3 and NOTICE.qcom-usb4 for details
+SPDX-License-Identifier: LicenseRef-LICENSE.qcom-3
 
 --------------------------------------------------------------------------
 
-- 
2.50.1 (Apple Git-155)

