Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348435;
	b=jNkDjRhg0FXksfmdtwI6gT2vIGAY5TzGW+UK39N23PRww27Sskc6PrAPoDjXKxsfaP4s
	 J5yHnPhzGc9H1iNZll++6KsCXPuPfuUcbmRqz/XQr0xqAxZRSFhmXln8Lqb7URTTlP2tp
	 l3MH10DmP1s7mPoQPwykY5lKLlDn2De0kdImIZ2bRh4NR7cMFro0a1CUHWurotfDxj+p3
	 7qoQwj2Pql4p/HM/FmkeYJVR2Nhu6BfZqwWB4c8akrj346E0KqyI6BuhLPA3GFoiIMa3U
	 k7TQ9GJLciJCAu1AU4T+rrSRDqQZ6Yq4SD60WK9+iN9RwdyahMuCxm8RlsIDk/SWXcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348435;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TR5cYDMqf/B2dwcGIq1rSOuVw3MEqtwGK2UdDBmFsH8=;
	b=pRv3JnsTezH/OO81d8UHHEH5RsRYYcZW5lbWgIbDozLaY7mOStegJIpShzh5H7Y52LJ4
	 UexlYI6lzmNqunJDYpz9bwoQ2d/xy/TgZPZ8K5mpi4iHAZKTd9Ts6q4B4HML5/zTbtgez
	 TTKCx8mwFkQbkp73DrjnGYk9f41Lsa2sMPyGI3O0JLOSAyB+HoRF/iER6jbJvShV6Muh8
	 TvC165kqU67DPohtghq7iVEIpxEQj9DfvOAFkPL76iATZ8eG+GRy7gi/NVGwh8x/148CD
	 wJ2sBTUmCf2aqoj3pFYurTfSDGTu5eekz3K7EqXhFjef4FnKlHNT8NNKUSH1474qiGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Lyvt3F41;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D22F606A321;
	Tue, 15 Dec 2026 15:27:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D22F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Lyvt3F41
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD09AI3134545;
	Tue, 15 Dec 2026 15:27:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=TR5cYDMqf/B2dwcGI
	q1rSOuVw3MEqtwGK2UdDBmFsH8=; b=Lyvt3F41xTsh3MpgWHOS0na/Yb/z9k0iK
	JQC9kvKKJsBY6JII5Jn33/upwNBGjNYfCZXyfEognRxNqakFgDkVqVddj4CuAFfT
	+ZsZWl4o9Xn4QA9D9BXMGdpIQr1198vOZe0YaLX1pua0NS2ibz68z1Yn9BgO9CL8
	yGuJIDsU7S4w7JZzzHbJzM7n0Eh8jVAzYCAPc++LbbvpL6HZVXQFNwBXsqvqzN/+
	FZV2gTfLRb1VLO5u6l4+5EEk79qXqyRfk7L3YhN5VfuHNQpjpEAdBU/O3BiE+qWH
	lytiUnKifm2mwcjtGRwE0+HfO7DQH99Nn9S+end2iVC5o5R8ra1lg==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyemg6pa-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 15:27:05 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD4LAj1379055;
	Tue, 15 Dec 2026 15:27:04 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhjtghtp2-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 15:27:04 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com [10.39.53.231])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFFR2p015073938
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 15:27:03 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D337A58050;
	Tue, 15 Dec 2026 15:27:02 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DAF2658045;
	Tue, 15 Dec 2026 15:27:01 +0000 (GMT)
Received: from li-7897874c-2179-11b2-a85c-c322b68a81ac.ibm.com (unknown [9.87.128.15])
	by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 15:27:01 +0000 (GMT)
From: Janosch Frank <frankja@linux.ibm.com>
To: pbonzini@redhat.com
Cc: kvm@vger.kernel.org, frankja@linux.ibm.com, david@kernel.org,
        borntraeger@linux.ibm.com, cohuck@redhat.com,
        linux-s390@vger.kernel.org, imbrenda@linux.ibm.com
Subject: [GIT PULL 05/10] KVM: s390: Fix _crste_fc1()
Date: Tue, 15 Dec 2026 16:21:44 +0100
Message-ID: <20261215152630.555303-6-frankja@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215152630.555303-1-frankja@linux.ibm.com>
References: <20261215152630.555303-1-frankja@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX0gBOY7TrI0Fa
 blP7vXcRzIJ9E4B8VxK6myrvIrNB2bmpaee7sj6gJZFLXGIZWhE+dKveJi5cktvhuSXLkapZXOE
 A3sEQIBJcy0KleXLWTIhYKZBW41CnkY=
X-Proofpoint-GUID: Q4fqqXQs2o-Lf3Jg2H3HKZorMvSl43L_
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b215c49 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=VwQbUJbxAAAA:8
 a=gzfbrQ9XVValjTpP_lQA:9
X-Proofpoint-ORIG-GUID: Q4fqqXQs2o-Lf3Jg2H3HKZorMvSl43L_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX6ci2IhJpCt3M
 p8K1zSLkjEWPby0PNiKxN98ba7tEE0TL8oc8Xs67+A/h+5YUJQGqe9Vjj3CGAVsNn0TuqTVv1Zz
 TJsB3UrG0jrlKbmv1g/ti2LkDxe9tGkchmsbytFK+n3vn743PQJqRSWzegjL2p8hDaC4ZpAOjVg
 KtkA0qCwR6FicpVPwzxFsAg6Vt6LRTk4ubQGLaJ5dYozyPNyS8GA0jp7wdGRHBrg1Z3CSYX+kgw
 4Wo6v1orkoIrrwephgP1YOouq6zFPkZJmP+KSgdY1afMHYpboTnIEmRxiZgR9Tf9bKxyEKwAB4O
 sRNjOcfkl/cO1dCn9U3FQTX8xDKttA0cRsxTf5aPyrA92xo0K4MXaugkujtyQWHn4OZ+ghv+Mzt
 Xn06w6+2DgXbV/XVSytCtF++2UU7dip7vh1q72mskhZFj366O+IitPMVLCeSAZk49aTmxkIYkAc
 fNb20tBJ172n1UOGYuw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150059

From: Claudio Imbrenda <imbrenda@linux.ibm.com>

Use the appropriate mask when creating a large region-3 entry (pud).

This avoids having stray bits in the lower part of the address, which
can be picked up by other functions and cause wrong addresses to be
mapped.

Fixes: 5a74e3d93417 ("KVM: s390: KVM-specific bitfields and helper functions")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
Reviewed-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>
---
 arch/s390/kvm/gmap/dat.h | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/s390/kvm/gmap/dat.h b/arch/s390/kvm/gmap/dat.h
index d273956b3eb7..02645ae79ec0 100644
--- a/arch/s390/kvm/gmap/dat.h
+++ b/arch/s390/kvm/gmap/dat.h
@@ -456,7 +456,9 @@ static inline union crste _crste_ucas(kvm_pfn_t pfn)
  */
 static inline union crste _crste_fc1(kvm_pfn_t pfn, int tt, bool writable, bool dirty)
 {
-	union crste res = { .val = PFN_PHYS(pfn) & _SEGMENT_MASK };
+	union crste res = {
+		.val = PFN_PHYS(pfn) & (tt == TABLE_TYPE_REGION3 ? _REGION3_MASK : _SEGMENT_MASK),
+	};
 
 	res.h.tt = tt;
 	res.h.p = !dirty;
-- 
2.56.1

