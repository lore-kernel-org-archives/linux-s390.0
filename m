Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655711;
	b=Sg941AgBIFyi1aFadNUfdMyQ0zlmpTtjf0FuGtDpwpbkUJYWT+vT0avZWm6Goj4RmPar
	 Jts1+RHS4Vknuc/+BtiR0b5kKewiaAdvM1nhgZCNPn8E8j40RRx30h4r6egBZCj24qKZq
	 zPhqOLuWdW4jriL9HNMlBeTZffRvCDQEEnkS1jyzm1OpWou0QKI/JSZ3KGD06I0+6qu/s
	 hS2rNk90b7/kcc2Psm6LB2aQcoBjnSuY4gHvRooniV8oX2UN0DWLm7kv3qa1qwJewn0WQ
	 z6Xgr53LhUxpTrpKbWvyprEnz5rZ4E9Em70xOcXMYa+7qnKGDhgsXzzL5l/GeRShaQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655711;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dzqezw4nBb1OOTfqERhO1cEaYwinHLkm886ePIzPG4M=;
	b=WHtEj+qyvqORCXE7jcvl1Ef+zeTGF4Xy7DrP+Ym2lWKvLHAEZx96/Y+kMX1ar1Gve+sd
	 XqRPNXOFT0IMl8ob6O7mH3jiYcVjvT4fKj3xrAPWXhz2UP5lI34ZCRIPhmP+M742jMvxu
	 KZLY/OMWCLLXS5kdq1Mndv+2VVKE2fZzSr7fR1KaDTXuguuOa4F9FfxeXEJxts3L7fk4U
	 DrG+X/MkdU4w74l8z1mp3GQZhvAKOYKC5oYxCYeXeQ79twZuT5PJqHabp0QY7yuPT/T9g
	 5bs/CdaXUjsaOJDFght2MOFBx4gqETw2gkqTSvsRo/vDFx7ul1PZE8MizIhTGgqoGiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=YzZEUxo7;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81B2C60A2624;
	Mon,  7 Dec 2026 15:01:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81B2C60A2624
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=YzZEUxo7
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AUAm02048801;
	Mon, 7 Dec 2026 15:01:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=dzqezw4nBb1OOTfqE
	RhO1cEaYwinHLkm886ePIzPG4M=; b=YzZEUxo7R+xvhW+QLLoRG+CjytMGUqb0b
	gnxes+eAzkCc7hWcuBzfUaVA2X6qqhAh3VyvgViKFwbG3Yr/U8q5BDES1MFJWxXv
	MHDYGD5NgPHOiGVX9QqE8EBwQVFV/eUw31kJII/fZgxr6hcl9T7MQVNqiIInpi7Q
	MYdyR+3qwW1zrPx4RaICV2uKDufcUK1NYvhKQOo3cZjs73blZBfc5iLBOLEhd+ZK
	aKUGAegIrFo0hg9uUh5n+c82MsPiQCUsC0Ts3v0epIO4aatm9c4RJCIWKIWyfEcg
	MFHh2g0W4E4a72rxteMpncKqpfnYltjWSCvRoSX3UlGPx5BP3usjg==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca431gey-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:01:46 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7ECLZk2395946;
	Mon, 7 Dec 2026 15:01:45 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcymxnf4r-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:01:45 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7F1isw22872644
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 15:01:44 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0F31758061;
	Mon,  7 Dec 2026 15:01:44 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A23C058057;
	Mon,  7 Dec 2026 15:01:42 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 15:01:42 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH v3 09/19] s390/mm: Implement HAVE_ARCH_HUGE_VMALLOC
Date: Mon,  7 Dec 2026 16:01:17 +0100
Message-ID: <20261207150127.1701117-10-hca@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207150127.1701117-1-hca@linux.ibm.com>
References: <20261207150127.1701117-1-hca@linux.ibm.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfXz5bEu7CzSNe/
 0c/mE4CZNdShyapIJhFF8cWyFWWI1lx3fOvfdyT7EtwbA+90CjQJVfOrtEtZmPLLOWYc+HZ2KBq
 EpYt6B34qXzHEaRNHPRGFwmpvI/KuijNCd4/Kzdg5lqMFKR7HfCEkfAbXjSq+XrJsU29yjWdsxk
 2k78bcEJ1SahrjnwemyQDzuLGAy9udRumoDEIbr7Z54C3aYUW/cK1rVHKXPHeBnhrNfX5zJfUfc
 snmZVK7T1E+S4hNnM1srKgleI7C9ghbBXYD0RsMFfv5hAcsLe7WCA9hCs55IiZfiTagffAVP+WB
 fGHjIvrqg+3PbLXivTMSgWamUP/wPyTL+agYnB2FRT48NKyIItU94vuF2E5P1D9bVNXkAK76BY4
 pRJRvEJ/Fu3fbpCjtku234BTc80Kx4NlRybKCFLd6HmpgBJ8Tbd7YiSAVYuHCoIZp43THFrD7tU
 NIiCj9cMwGCHOktX2ZA==
X-Proofpoint-GUID: 2CxMM795X-T2lFE2qSTmfSPTUmof1k2w
X-Proofpoint-ORIG-GUID: 2CxMM795X-T2lFE2qSTmfSPTUmof1k2w
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b16ca5a cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=8J6KsVK4yyx43ol2u60A:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfX8aBXTsFONPgS
 8fDeUxbA8g5bqtERuWWOgdQ31pGSwCe++NmYzGI2fkyESoVptLYjSMtVy9TJ2QjrU9RCAjfM+S9
 krSTwPcic+FpHy6KnaGuOvQHYBE8Yvo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070049

Select HAVE_ARCH_HUGE_VMALLOC, so that vmalloc users which pass
VM_ALLOW_HUGE_VMAP (vmalloc_huge(), kvmalloc()) can be backed by 1MB
mappings if EDAT1 is available.

Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 arch/s390/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/s390/Kconfig b/arch/s390/Kconfig
index 7f51a95e4d71..04b401e9b680 100644
--- a/arch/s390/Kconfig
+++ b/arch/s390/Kconfig
@@ -192,6 +192,7 @@ config S390
 	select HAVE_ALIGNED_STRUCT_PAGE
 	select HAVE_ARCH_AUDITSYSCALL
 	select HAVE_ARCH_GET_SECUREBOOT
+	select HAVE_ARCH_HUGE_VMALLOC
 	select HAVE_ARCH_HUGE_VMAP
 	select HAVE_ARCH_JUMP_LABEL
 	select HAVE_ARCH_JUMP_LABEL_RELATIVE
-- 
2.53.0

