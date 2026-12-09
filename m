Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812732;
	b=qC6xYM0ruq63ZpHjdd9Ohcn+3IDzWaxcYmPVYgk7dbmVqeO3EfWPDXp0CLT9RMxnpQCL
	 5fdGJrOIZXvee+35zpdqLquemSGdqmGIFF/uE7vD+uIKQZz4KyXPFYLhjZcU/IMOcIPWW
	 Wri3ZJy81F6gY3M0e+CMtTxH2OF5hbW27lS4FHAyS7A8tlX5KXQ8oSEDuRoyE9/3QS6wH
	 DJ+MB8eyhOpEj2HotQABmlMEJFTH9YFD7B1b+GYVAenCmu5jRmCrHQAJYzW2xEXPv+H8m
	 6D7/QmU/7P6HvBjM2+EGxpWdKesD5BYdjhsWOhAXbRNoQkjQ5RywpnCaIXjyZ2ZrEmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812732;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cERudMvli70AJWWnPb6GeGQr6BhSns683Fw2t395L7U=;
	b=LW+quIBdPMj8WTekfAq4JAb72LEarXGqbcBn2vpUGWBleCAzKzoFnI/Ia6RHfNLmUKv+
	 JWnivnIyjYhCp7CGg59OH+Jtm6S34C3JMZ6hZnKiZQ7H4JqR4YbAW7u0JLKMzr1zhNKjT
	 n4L4LYEMRKal7/EiXR5A0xYx67FPFwIX/hdVwmgfmp/aLhYDCWW7z+C6ILyhy8zw2eLDe
	 S8EsjRq7ShYMRofOEkkLMrSIzTw/QVrBEJ839IpYOIKbjA+TN17wyxgvlBk9ZrQH1nQbQ
	 qEIy2DndH+1wYXIgUzAEuPK1XMxhBDTLzIeyvt2+2yC19zb/+N6D960C9q2sz2MEu2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=AZv1UsSx;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CF05606A32D
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 10:38:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CF05606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=AZv1UsSx
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AUG6W3495317
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 10:38:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=cERudMvli70AJWWnP
	b6GeGQr6BhSns683Fw2t395L7U=; b=AZv1UsSxmK1g+W46TQS31aR2okAZv7BQI
	fVqcsiJjQN3Rm/zs03jBuV/U33jLz1zYQxVfxirmtSA9jGUAWpOvaMVuQCialerb
	vSkeL29Z7x/k1C+Q+cOr2a6weFHiohbBZIwcl3ZQoDrT/7f+dxrfjZUSNXcL7FKf
	vvoQS9bHtLVtueemRvFSMiT6M4y3pH1uVSAi5UiBBvBFqbXJ62PeT93amMq//tB4
	NLaxmLyq75rhunYNqu2/nC3rw+2mBd6bVLINNHTdt/gJ6YkXF1j9guq6dpTBk5+H
	462iBoEJAKwRfTPzvKzHFV+7s8tqo7OPp3Qyars8haCRk7AsHoabw==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78uf6t2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 10:38:51 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AYOPD1413881
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 10:38:50 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jegf6mfd9-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 10:38:50 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (smtpav05.wdc07v.mail.ibm.com [10.39.53.232])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9Acm0U28115518
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 10:38:49 GMT
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E43B058075;
	Wed,  9 Dec 2026 10:38:48 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B1E8958074;
	Wed,  9 Dec 2026 10:38:48 +0000 (GMT)
Received: from tuxmaker.boeblingen.de.ibm.com (unknown [9.87.85.9])
	by smtpav05.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Wed,  9 Dec 2026 10:38:48 +0000 (GMT)
Received: by tuxmaker.boeblingen.de.ibm.com (Postfix, from userid 55390)
	id 49EF1161427; Wed, 09 Dec 2026 11:38:47 +0100 (CET)
From: Sven Schnelle <svens@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>
Cc: borntraeger@linux.ibm.com, linux-s390@vger.kernel.org
Subject: [PATCH v2 3/4] s390/probes: Blacklist functions to avoid recursion
Date: Wed,  9 Dec 2026 11:38:32 +0100
Message-ID: <20261209103833.3954749-4-svens@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209103833.3954749-1-svens@linux.ibm.com>
References: <20261209103833.3954749-1-svens@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfX88IXWdJqvNUn
 TyFExoRjM5HRx6sM/12vuuuz3cm/evAskvASDZGyEJhW0M6gJ8Nkj12k4KthyJjY9dsKOZi5RF1
 K5/RsvNS4BLTM5E3YY9TUTEXQSOL7UebmKkwlD5gsBMXNdI3P0NgdftPEBOMZJAOMKdy3SNg+UN
 rH085/6Bz0U5AQeamRhABPaUI/2LvISjWP2zaPuSB16BlHWk8v8VRhZpMZExBN6bYwhdW7R5h93
 lW9S99qy4KTEsXwp4PC9qhoCU4i97IQP6SPJ8oAp2H11H9YjhshLvrkmLfVkAoqCB3ar9lRPHHg
 7M0rg5mkz4u/2TcYex8yVXvWJdChKqv2VF8XStp60rdBI2wZQgJQzzjD6LV9BVK4qbPGvlNBg37
 iXStndye/5S0kWAQMjE9xSdafLtNwMdE/18Ed+yXN9Ej/S0fAXvN+l88XTOpTqbkByZmB5ZINgE
 ULrr1ac8xXUdrluFMag==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b192fbb cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=Jbty02ZX1N2vOtlHY58A:9 a=0lgtpPvCYYIA:10
X-Proofpoint-GUID: Pjd_mYQkdAzg-k5jdJ2uswzOJE-0G56V
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfX56uHkVxbox12
 gW+k+czG6nM6TjqOvXU1tCqecNdMwmAg3wVPGULR8u5hrvz5RN81amiojMgcpV1vK3zOZpwnM2w
 nvyz40IxMsYxGkUy4LnwdS1glh7kVr0=
X-Proofpoint-ORIG-GUID: Pjd_mYQkdAzg-k5jdJ2uswzOJE-0G56V
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090038

Add NOKPROBE_SYMBOL() to probe_get_fixup_type() and
probe_is_insn_relative_long() as they are called by kprobes
itself.

Fixes: 975fab17399a ("s390/uprobes: common library for kprobes and uprobes")
Cc: stable@vger.kernel.org
Signed-off-by: Sven Schnelle <svens@linux.ibm.com>
---
 arch/s390/lib/probes.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/s390/lib/probes.c b/arch/s390/lib/probes.c
index b637326e22c5..4b2b9b880397 100644
--- a/arch/s390/lib/probes.c
+++ b/arch/s390/lib/probes.c
@@ -125,6 +125,7 @@ int probe_get_fixup_type(u16 *insn)
 	}
 	return fixup;
 }
+NOKPROBE_SYMBOL(probe_get_fixup_type);
 
 int probe_is_insn_relative_long(u16 *insn)
 {
@@ -170,3 +171,4 @@ int probe_is_insn_relative_long(u16 *insn)
 	}
 	return false;
 }
+NOKPROBE_SYMBOL(probe_is_insn_relative_long);
-- 
2.53.0

