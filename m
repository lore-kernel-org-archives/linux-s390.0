Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581774;
	b=ZZcHH9cy9Dnm1fhSifUJ3fAL+mFwcQ7jMUJFxoAGqRcC34yqfQqlytxgv3FWW06223wO
	 pKTC/LzqbuiAilxTAR5RB6oJF7iboGVIdZOF6dRThT2YG4KOZ0qyH5IpgfoBM6N0l6PxU
	 vjDQuqNRlMxKMb2BVo/3MNuCu4jHD0CwCZIq7tvLgsD+G4yjGyYE/7z3OXD/HijMTY6t6
	 BM8JBqAqu3gKEywlEBvxwJtjCzB0ci4ut8wLR4W+WvZPMjGhVHHTbbET/GI2wiAY+f0PZ
	 rtGdXiCrOsj8wHtERiRNC1av5z2nApbxwRlhqoUJ/KzDsu9FF+8FbQ9BWyiWoHuitjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581774;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dzqezw4nBb1OOTfqERhO1cEaYwinHLkm886ePIzPG4M=;
	b=FFmLgorvmRf9YeHvNl45UEQwQjh314vuhZv2hi7HycVfvCja0B3hJ4mqZMXSgf6ukor+
	 m6Y7+/b3vUW4YkVK7ZVuK2x4oNHJZWl3DONvrC9R1UOPjmnNAifvm03RWnjnC3db1rSLN
	 g9fZZzyok1gIin7WJY5llqsQI9DJCp2RTTRamjx/Di2UzZfit1xQoiXCalzc2ev7yuFLJ
	 xtojXONnzGAEtmPifUiWmoP3yxfEnBP/wf4Isc3jh65BsMie8RWIk6qCTmkre8d9ifhjq
	 ITSjz4u8uHTpFj2ndLSH93pI6mz9LHDIuXWJmQFjK9TdzJcSjkqJHTeMMIWJ37yNgQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UibwN6Om;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5384660A261A;
	Sun,  6 Dec 2026 18:29:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5384660A261A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UibwN6Om
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6H1ZVf4073104;
	Sun, 6 Dec 2026 18:29:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=dzqezw4nBb1OOTfqE
	RhO1cEaYwinHLkm886ePIzPG4M=; b=UibwN6OmQumwGVN7PKbcEtbB7dKt7yw7A
	QaF7peAHec4pJdGJ1xK0dO2zUHLCQhuAhB1ZStr4vB6wu4rBBQEjE2msoTqeBGJr
	d0TKZZMvttn7S2cJRJHB+DonnXrH0pH8TzWbWzrj9tUEOenz0GPdnY5xZSTX+GHj
	ZjgQpX6gKvPUUTVaGVOFrjZ5LKIOUEgidQ6/BGZPyJiIzefsLgejayT8o69RdISJ
	HRBdzdFM4DVeRV67pu70NHfADhElnHDauVyd6X2/ms9NaRJ+pOVKkISz+i6qpxSV
	9DFwId6C6R2S6RO6RZ9kXwdvBoW48r/pF/SVXZADbrL8FxM7qTmNA==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca8rwasw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 18:29:31 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6GnYqe120774;
	Sun, 6 Dec 2026 18:29:31 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcy5gt65d-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 18:29:31 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B6ITU0H13828782
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 6 Dec 2026 18:29:30 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 12D9658052;
	Sun,  6 Dec 2026 18:29:30 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9A28E58056;
	Sun,  6 Dec 2026 18:29:28 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun,  6 Dec 2026 18:29:28 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH v2 10/20] s390/mm: Implement HAVE_ARCH_HUGE_VMALLOC
Date: Sun,  6 Dec 2026 19:28:40 +0100
Message-ID: <20261206182850.1758673-11-hca@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206182850.1758673-1-hca@linux.ibm.com>
References: <20261206182850.1758673-1-hca@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=KqjYSmWN c=1 sm=1 tr=0 ts=6b15a98b cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=8J6KsVK4yyx43ol2u60A:9
X-Proofpoint-GUID: mfkMjg7LmFZPpJDgTdMe2uUpoP1ZoK3T
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDA1MSBTYWx0ZWRfX/0XtCHUSvTqf
 Zc2W9mXUNhyVlm7da2axOPzuBnQQ1TG8D4RjXMiyDLonIS0zkpnMya2psTM1MCf9kQWaRPFgLNJ
 uPP0nccHQEABa4yJatEfY0m1aPgBRSw+S0eiYIPKjqe7vT8iMNE0NfCVNRiVSZj0GasRlF/L48p
 QrdVecvaGhFw5e7++/3Igbf5fFa1l0ZqDQfb1NNYmc8MVnd5S1P9V5zyCdgc8HiXsLQKpv3eKS4
 zIhjTZFjbo5LYxZxFHu6v+daY7ESTmjWJoSZqGP8Biv6avETQNlsjh840bpA2B35C3oAdjblilJ
 b+Mr2iq/T3K/Nzppw4bSRsLOFv6WETJEFVdVcuDa+FvlfJ6wigWWg7kC0KHqVkyvncuGXGUdGjs
 OdmP/r1Ne90c/DBnBo0oFLy+5NFujzyxu0xUDXdy8iN4TE6wgT54MB/e4xBCsEicl+p4kDUmTSo
 9sN7QVRm3kmygs/iCHw==
X-Proofpoint-ORIG-GUID: mfkMjg7LmFZPpJDgTdMe2uUpoP1ZoK3T
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDA1MSBTYWx0ZWRfX/ozJNjwLRvse
 TXGjYJ7eLguAiu5E0r1nU/XdiF0FNOZdbL4OupopIOmLbp5rZT7i/1/7phETCMM97XlCwrFzHSZ
 dZwJHGSjkWbHnq2NxbZnkCxnbjvuGTw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 clxscore=1015 spamscore=0 malwarescore=0
 bulkscore=0 lowpriorityscore=0 phishscore=0 priorityscore=1501
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612060051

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

