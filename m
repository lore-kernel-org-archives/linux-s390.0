Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393693;
	b=tTM/3TBAwREnsmbyNzFLmS4Y58OSckX5he6Nt8Q82UAAy3/Ayg+a6crLaoWTPBsDKpRW
	 t3xrWWinLbe4RrlsOM9xUTqLKRMZeB3+4uyX6BqnU7ud78Kn0Av0Hj6c7IFNuhAET4d9s
	 E8M/L/OPDYwC79fholHFRnIob1TnY7J3q31gtJhIj++0MTgkaw9ObpFJD62mEg23qeAZP
	 pEWpqeR8vo+qwwV7yqf9Ln47OFk70JdlRmHy7oPEsIDme8hNf3DAroZeNLThyeLWjD7fE
	 xL7BTFFwbvEeoq1JSbqTKEGybCkA4CCwkW4d3UYGQLV39PKU5P48hncPHKfZ62wHpHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393693;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0uhFGnGsc+q5yNL/Oik4dJI/D14HwTM4JKq+vn9I/Io=;
	b=JbCBbRYTkpHeftRzu+0MPa48hqfhBYAobCWveoAOP0peG23MIjyEiJMTxS0wojEanvq4
	 9edmGb7tCiQfBpr3jfyXTZz8mBQJ+UzUXqHGsec4YEeS2gM1QLfVDx51VS92hG+LcQigo
	 TwFM6Ypsu39uaXNpAi4xQB0RNH/e2fKcI8XV3IRrm3K3ey65buyTnqNq+kgq7LjSR7wu/
	 C9edJdJE/4YGSWLr3jFL7yqwBNKljuxAHDosPzX3SNMrHSy7t/7PU8GSfInHVpfTQxn5U
	 6psStHlYPidfakrmxTtldQvBC/02jV9IqEby4Jjy2rHe1XyWvnXvVKtEXuxMrHIvn9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=IjkrU0ho;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9EB0606A322;
	Fri,  4 Dec 2026 14:14:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9EB0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=IjkrU0ho
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BYkG81973906;
	Fri, 4 Dec 2026 14:14:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=0uhFGn
	Gsc+q5yNL/Oik4dJI/D14HwTM4JKq+vn9I/Io=; b=IjkrU0hoA4tw+LL6jYDVlv
	kGo8H20C7kJSQK8ICOCIcDwMvEV/KxprOCtMolk1dQwedVhKZ7bxSmb3drvOILC8
	wqFDcyfsGgbLqlHKpoEzKiCiYF2h613vp9Yf+Vg3OsP7EcP3pkl19EFHORR1iW6h
	PtsC1hdkhWpOIuCZ2Odphac1rtVGpAEDoQ3YV4fBgEkO/YyjvQlmmK+0QiUnGGnc
	7rbiyngRIWzXY8i2HlNKRECFLxpYLj+jxevHKP+7uDktX4V6Hagi1etHBCZgL/NM
	CWBYrEpPvDxX5BfA+HtS5Zdh6Pzdx1D7KEdVK0QBcZzjJI4IaZW8stRH2GqWAzYQ
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqghj458-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 14:14:30 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BJL1G3436010;
	Fri, 4 Dec 2026 14:14:30 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jb2wa6e4k-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 14:14:30 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4EESZL39911762
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 14:14:29 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DF43A58056;
	Fri,  4 Dec 2026 14:14:28 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C9DDC58060;
	Fri,  4 Dec 2026 14:14:24 +0000 (GMT)
Received: from [127.0.1.1] (unknown [9.87.85.9])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 14:14:24 +0000 (GMT)
From: Niklas Schnelle <schnelle@linux.ibm.com>
Date: Fri, 04 Dec 2026 15:14:02 +0100
Subject: [PATCH v6 1/4] jailhouse: Fix leak of device node in
 jailhouse_paravirt() on non-x86
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-ari_no_bus_dev-v6-1-855e75237600@linux.ibm.com>
References: <20261204-ari_no_bus_dev-v6-0-855e75237600@linux.ibm.com>
In-Reply-To: <20261204-ari_no_bus_dev-v6-0-855e75237600@linux.ibm.com>
To: Bjorn Helgaas <bhelgaas@google.com>, Huacai Chen <chenhuacai@kernel.org>,
        Jan Kiszka <jan.kiszka@siemens.com>, Rob Herring <robh@kernel.org>
Cc: Juergen Gross <jgross@suse.com>, Ajay Kaher <ajay.kaher@broadcom.com>,
        Alexey Makhalov <alexey.makhalov@broadcom.com>,
        Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
        Thomas Gleixner <tglx@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bibo Mao <maobibo@loongson.cn>,
        linux-s390 <linux-s390@vger.kernel.org>, loongarch@lists.linux.dev,
        Farhan Ali <alifm@linux.ibm.com>,
        Matthew Rosato <mjrosato@linux.ibm.com>,
        Tianrui Zhao <zhaotianrui@loongson.cn>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Gerd Bayer <gbayer@linux.ibm.com>, linux-s390@vger.kernel.org,
        linux-pci@vger.kernel.org, virtualization@lists.linux.dev,
        x86@kernel.org, Niklas Schnelle <schnelle@linux.ibm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=903; i=schnelle@linux.ibm.com;
 h=from:subject:message-id; bh=pUV3V/oOl+zaDSfXkHD9QN/f1YRv94EXaT8OUq+hAyQ=;
 b=owGbwMvMwCX2Wz534YHOJ2GMp9WSGLKFTu161WoyIWbuvFm9IgUh88Lrr5Sqnlkve+qk5XuNC
 cIz5gSc6ShlYRDjYpAVU2RZ1OXst65giumeoP4OmDmsTCBDGLg4BWAiuRMY/hc+tHpwadWuDQyn
 P4ryX+ZkP7HeyvXeZomKF/1agh25suFAFfl2E8ztNBYmR+uuYBE+pvupU634YGZNaLiV1fd5Igp
 sAA==
X-Developer-Key: i=schnelle@linux.ibm.com; a=openpgp;
 fpr=9DB000B2D2752030A5F72DDCAFE43F15E8C26090
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: YHPhPcWaeP079DA5XlyAlKQCygI4ex04
X-Proofpoint-GUID: EVilYViN6R27buX7qnokMNZgovPOdN4b
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA1NiBTYWx0ZWRfXy9SiyKPRdMDj
 9VMZMGlOBeq9vbqjDmlAk+8MMaYYW9gY+8SPMvl1k4R20xV/KEaHzOwCq6frkQ6PN+p8euqPNho
 B0Z21ZiG6O9mGZEh5wKEfcVIV8J1ZhzDuNqyyI3taoRorXHK8lyIJ2aKl7CToNpraaRdNkI5wGK
 a6Jk3G+lccyafzMllHqaW49u0/Kp/AddVEJ02TxLNz0leUWS7u9QM9Zv5Wst2QQfcVqcxrM6fRz
 OJEXpnX/rGvujO9bbtzLlm05HFGW8f6LcgN35kHiP3ETRxoTlUye3XuhTRTnQtMnCcylnljgy4A
 xGx1WFsNXjtF79Lm5Ooi7AyumZObi81LPoQQhDE+VagA4iIiIdWZ2w8gzwo4BOGWUDurr3D+RqK
 vWkUEfStsD3VthyAf+bDh+X8luq2JsUaMj8FYm37CueyNRXYyw4u2lbFfGtTFWJ8VIgO1rFW79b
 qn/yAQYvLd2GjrnzFxQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA1NiBTYWx0ZWRfX38UfjEq0LrIE
 DqXhSsfbq+R4l3wdJZ6dn6IexX2WxpBbEdhZkt/RQcPmxB9igcDClZjtbAJ5spQA3dQ9tu88OSJ
 w8fvqa9gxEyJ5yNvXl0Ohw6MAk15AZI=
X-Authority-Analysis: v=2.4 cv=Uc7E26SN c=1 sm=1 tr=0 ts=6b12cac7 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=0zS2tHBYOXpEks35mt8A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 lowpriorityscore=0 clxscore=1011 priorityscore=1501
 phishscore=0 malwarescore=0 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040056

The device node returned by of_find_compatible_node() is reference
counted, so drop the reference after lookup.

Cc: stable@vger.kernel.org
Fixes: 63338a38db95 ("jailhouse: Provide detection for non-x86 systems")
Signed-off-by: Niklas Schnelle <schnelle@linux.ibm.com>
---
 include/linux/hypervisor.h | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/include/linux/hypervisor.h b/include/linux/hypervisor.h
index be5417303ecf..ce5a173bdefb 100644
--- a/include/linux/hypervisor.h
+++ b/include/linux/hypervisor.h
@@ -27,7 +27,9 @@ static inline void hypervisor_pin_vcpu(int cpu)
 
 static inline bool jailhouse_paravirt(void)
 {
-	return of_find_compatible_node(NULL, NULL, "jailhouse,cell");
+	struct device_node *np __free(device_node) =
+		of_find_compatible_node(NULL, NULL, "jailhouse,cell");
+	return np;
 }
 
 #endif /* !CONFIG_X86 */

-- 
2.53.0

