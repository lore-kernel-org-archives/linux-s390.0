Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998762;
	b=P7IfjK6QhLkGqaqn3zg9uNZt4QUgepC1th0WpM8iowLV6TzApD2jeScGyLF5JMg0BqcR
	 qndiNv8Ia4ZEsYTwZdS7/VXanF62mUDmCHSDkSqARhXhbcVagd5W/UT6fUa2PZ1Ula/iD
	 PTYdtv2zZWuGEV5nrA6N9loMJ0/2+4qy/nT+qyY+JOBN8zySY9zMMUE3tBXfA8uRfrxBT
	 7UP/z0IfmE54Rrq2vZzeobB3A3XmNRQt2gymGg3rySTZnHhrlC6w0qAZwLipgkCYyJkWh
	 0GkgezTp5+2NFer09Kcu+iz73r+7Oc4nUwt5pfqjhJoe+E3nsS5rBo5R8vP/iLLp8oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998762;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ljiRtwLKnRSRS6hzZ65lPNcpYUcO0kOH8Ya2CgaoLUc=;
	b=UG+DwSkD6A7fohjnt7pTM1IHZIPHHV1g9W4m3wgFSQnduGZG/oWpccDbaYdQ+ka+Fbrb
	 W/ZNonXMdwtzuelf6fp5z9YDp3pfehr6IL8eKrKCe2Xl+VBYP9D075F84XJ9KlCfIhdqc
	 YEjAnkvPQnjim4znElyjVmNkIzR5kBkMk/uq84LGLep2IFWArW6lqeZXR2dHJJCIX+RQS
	 L/jHPe2XTP9vKT7dTdveM/Z1foSFuELBPLp11xZgok7n6Rzu7T2EaID5SxFdltUNbMJ24
	 i8XVUh82ivg1uVZ4N24y3VXhNfKa6JI+WJiGwJZuyRgWLzP8naW873GdpMtApGCFRsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=jvZnm82j;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1426B606A334;
	Fri, 11 Dec 2026 14:19:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1426B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=jvZnm82j
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB90PCH3856760;
	Fri, 11 Dec 2026 14:19:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=ljiRtwLKnRSRS6hzZ
	65lPNcpYUcO0kOH8Ya2CgaoLUc=; b=jvZnm82j1SP9rHfY9308FObDFNOYJFUil
	nMQAjLQM4+bHLB7LeM7I8NPX/WoAvEU0Ska0D6NptSPBGyULW76UbVj7hvoid3Ih
	27dhvvjJZU86PNp00Yk1khSx6z93mOhl6+/K7iCClb0OVSmHvaVwxNuGqPcImbgR
	FlIVG0Oz17vt/s7C6EPEtigI5a/Ugu6RqgIIvSqs+exfnR1Ak/bzfZ37wFvu30oC
	h11zDcl5xntWFS5uNX4y0UGpgYbqP0tu05WBYkcPj58nOd5Q60rXVzJj3XJwgV4t
	YxvycqYuziKHDkZ43RqBvQ0Qu5AhHAhRIzdpnngk2APOzXc5AweJA==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy843ag-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 14:19:19 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBE0H8t1361331;
	Fri, 11 Dec 2026 14:19:18 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfjxuy5q1-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 14:19:18 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BBEJHUH26542686
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 11 Dec 2026 14:19:17 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5DBCF5805F;
	Fri, 11 Dec 2026 14:19:17 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E1D8A5805C;
	Fri, 11 Dec 2026 14:19:14 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 11 Dec 2026 14:19:14 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, david@kernel.org, frankja@linux.ibm.com,
        borntraeger@de.ibm.com, nrb@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com, schlameuss@linux.ibm.com
Subject: [PATCH v2 1/6] KVM: s390: Fix minor UB issue
Date: Fri, 11 Dec 2026 15:19:06 +0100
Message-ID: <20261211141911.286908-2-imbrenda@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211141911.286908-1-imbrenda@linux.ibm.com>
References: <20261211141911.286908-1-imbrenda@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX7LfaCyws7oww
 QfrOIFDfVaxhKEqZzqFzQadVw3dievmfLP3s6Liju4L7Ln+vQIpO1q5glJRVjlt1DxqDxF1WCtQ
 DCCOW9KhrC9h/Z8LF1MJIjPo2Dj5wOolhuJyo2YGeexxaLyjKRT+BUgSecIlWcnepOjUUQY+0SG
 I85LNwYsY2haHa+TPLDjXNxc+5QO53VCXqRVsy2HYadSSpIOcDLHmfbQywggv1QPWAIYaqjlB1U
 PBK+fw22fPxZVjTzjQZuBUKVjg32WJDvzJoGKVYj6cDukLfavSsobW/i6/U3hBaJey/E/caaZFq
 LfoGcqLmI11a1cTsIgP6czPxQpfOScP7SfErVm8lWI15x0yKVqs8Ap8+/MN0yw5ZG5NSf1bcaCc
 gLJKWlJ30ly1u4r5u6l79CAeSTGh/SXHu3Mq36t0tkS/oMZJYnJXrCZmyexDUqA83D8r/UCU0Ev
 3ilENZidky4QChDtxmg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX28zejl53nGKB
 pnhcH6jCK6E67xoPzCzsX6bXvkzhy9ESx1c4BPyiubXuKQmbwzc+guMrKsU+6girxp4Ll4yM6bg
 Gf7O/ybEoQObWzyaU8B/Y0tjU3pEMy0=
X-Proofpoint-GUID: 1JIsZEymEhxsGUvV2y5jzIcO9N1976gk
X-Proofpoint-ORIG-GUID: 1JIsZEymEhxsGUvV2y5jzIcO9N1976gk
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b1c0667 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=pEybhg4q-Ij9yWHYBN8A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110055

Since state->bits is an array of u8, the value gets promoted to
(signed) int when performing the shift, which might shift things into
the sign bit, which in turn is UB.

Fix by casting to unsigned long.

Fixes: 7b368470e1a4 ("KVM: s390: KVM page table management functions: CMMA")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
Reviewed-by: Christian Borntraeger <borntraeger@linux.ibm.com>
---
 arch/s390/kvm/gmap/dat.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/s390/kvm/gmap/dat.c b/arch/s390/kvm/gmap/dat.c
index 02bc874d004f..c3cef509a7dc 100644
--- a/arch/s390/kvm/gmap/dat.c
+++ b/arch/s390/kvm/gmap/dat.c
@@ -1279,7 +1279,7 @@ static long __dat_set_cmma_pte(union pte *ptep, gfn_t gfn, gfn_t next, struct da
 	struct dat_set_cmma_state *state = walk->priv;
 	union pgste pgste, tmp;
 
-	tmp.val = (state->bits[gfn - walk->start] << 24) & state->mask;
+	tmp.val = ((unsigned long)state->bits[gfn - walk->start] << 24) & state->mask;
 
 	pgste = pgste_get_lock(ptep);
 	pgste.usage = tmp.usage;
-- 
2.56.1

