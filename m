Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314540;
	b=pKt+0DAW/urtTA5rx+Gx+cl5l2/F0XQXZPHRDSY2e2b5ArUu7mKu2PusU+EBkTKVIM6/
	 Yi8mOoueABnZGQ6LaQ3sr59VxMYNcRTmYqOt3obxzb7aktWFIEXkGR03pRxAP2fZnuO9q
	 b001+QqWTy5232eboKRU4qmBvx9XeZre6fUALeotZJoTZ8ZknleZuy/HMxz9p+c1qZP+1
	 sq5HJ7h7EgF0OggUJgrqRqXx9k9uawxk7NAhBywuNy3JgpvvM0jsvwVg59DhLxwv26/+9
	 CTrTadcS7Yz3r1b6kqe7D9Lp1SVmeRlk2ozBaXwFkrpMH8UJuXIVuM8CsTzTtd+I+RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314540;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OdqaHeFPv0UfoKb6V2Ej/gK56kVcgSiQcMXHWARJg70=;
	b=j3qY6X5KcuHpcwxTDbZbi8b2xKb4RW14ETaDEn2YSXOhuZWuQrzi2VcRI7+jIllCVqTM
	 A+zxXSFfzJdp7SaFHkeNBb8lVJEIfmOrW+fozj2IfpOC8fzzHA5K5r9dlp2SemSHG49hG
	 R/zS77N/vtaQbURTn/XvTdBgO+ahSVdeMavwuzVNy+aTZprEJ7tq+/ARRVK7mWXT0PdnX
	 Cx/pjsMcE5pQSCDmoaEYXWMyaSGz1H11LS6PKp2HsicTF7QZfJpU8ar5KZosBgVhT9mav
	 Bk2cDZzEIxAW6oIYeqUDMQXXc9z+9v121FlVNQcq9+iO7bjfOE9ywmZi6x3Fq6ZDutA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="Vc26N/IS";
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BC5E606A6A4;
	Thu,  3 Dec 2026 16:15:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BC5E606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Vc26N/IS
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3G4ij02575095;
	Thu, 3 Dec 2026 16:15:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=OdqaHeFPv0UfoKb6V
	2Ej/gK56kVcgSiQcMXHWARJg70=; b=Vc26N/IS84rUboMQU1CY+XVJ99sdmdZjL
	XtyWUNNLsjhm8zk95tv9GCSnbGhpOffatvkUds4maplx2Pi/BrN9KL83S/fBZZPX
	HGTzdHQgDfvb5c2vMTYaPsNnNUhjEg7J40+ZI1UVm8cIVA4Igi1a4iE+aUVRfqzU
	N+Xmnw6HTUZFXBCwgGz+3/bofh6F2V0GvMUhMLVzWK7eKOezxSk8eCYQQQEjmK+z
	Vy112YeKpAnbayu0AtXvZGxR6GwZI0tPh7sHKvuc0wjDk49tucBrmjgOcaSgL0C9
	GMWgvxH3fCADq91AO0tqUxPJs2wl/PQlG/a95ICLt32v8/qs1SlQQ==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7nchyvjn-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 16:15:33 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Fp3EQ771729;
	Thu, 3 Dec 2026 16:15:32 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb7h98xuc-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 16:15:32 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com [10.20.54.105])
	by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3GFSh550790810
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 16:15:29 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A42822005A;
	Thu,  3 Dec 2026 16:15:28 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8293120063;
	Thu,  3 Dec 2026 16:15:28 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Thu,  3 Dec 2026 16:15:28 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, borntraeger@de.ibm.com, frankja@linux.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, schlameuss@linux.ibm.com,
        gra@linux.ibm.com, seiden@linux.ibm.com
Subject: [PATCH v3 08/12] KVM: s390: Fix *_test_and_clear_softdirty() functions
Date: Thu,  3 Dec 2026 17:15:23 +0100
Message-ID: <20261203161527.188235-9-imbrenda@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203161527.188235-1-imbrenda@linux.ibm.com>
References: <20261203161527.188235-1-imbrenda@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfX2cyPTkFsNYH0
 TeZNQBsceZXC0JIaUkyKiVDUiL1NUDUJsV2QKghkUg8mblMiXIAjD537gv8ITxYmtHIk6uwUAq/
 dCUhPFx6N6zSjVLpkVPhWK9ekuB1/kfxaPGdmMDar54fsZhwUENo+B0wBv3gxI9+I/6IVGLL7fX
 T9W6RjcHHxIHHHhiESFait0CP9UCB7MvCyJAWeVHmddhLudxQ52JpxgAEBn3mKxUY17cC9KoloG
 HKhJtFDH3GEa9gatzFAtJGA7K7mCRr9byNjPXjnKSCSkVAnIXc9tJA3pEseyrKVgYzUWswT8YmE
 c0Xn+NxSRatnmDZGx0Ehkfceb412Lcgjshw6hn0ldF3cs/nEO8dRDTknnQ+i89nEMMfYmrMNixT
 KOxq+DBwvBjPDDTIaCF4aRMjqKEc19X564uqHjOtszd/w4kQyExWOJuB4Qzn3e+qPpCsA9qTeeA
 96ZvsDlKMMluuvPmdHQ==
X-Authority-Analysis: v=2.4 cv=Tt5zFzXh c=1 sm=1 tr=0 ts=6b1195a5 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=976DjLjq2lOgM8JfavkA:9
X-Proofpoint-ORIG-GUID: B6XnrlB2L9qHtwt_5Z_IdGhWJRDFwz83
X-Proofpoint-GUID: B6XnrlB2L9qHtwt_5Z_IdGhWJRDFwz83
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfXwsNM1njE5ECb
 7eqpaosUHi9Xw4iectkkn7xcFzTVlmFypXtLv3ZP1EtluzLKqaIiLz0x8pI0MsKXGzU+oy7RTm+
 2wBp3gLejIDcWleY6qGRxwx7ehPfi4k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0 clxscore=1015
 adultscore=0 malwarescore=0 impostorscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030064

Do not skip non-present entries, as they can be soft-dirty, and need to
be accounted as such.

Check for the invalid bit together with the protected bit when
determining whether to skip an entry.

Do not set the protected bit if the invalid bit is still set; the
invalid bit is enough.

Fixes: a2c17f9270cc ("KVM: s390: New gmap code")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
---
 arch/s390/kvm/gmap/gmap.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/arch/s390/kvm/gmap/gmap.c b/arch/s390/kvm/gmap/gmap.c
index ca196a474f83..3d381f63e4e8 100644
--- a/arch/s390/kvm/gmap/gmap.c
+++ b/arch/s390/kvm/gmap/gmap.c
@@ -584,8 +584,9 @@ static union pgste __pte_test_and_clear_softdirty(union pte *ptep, union pgste p
 						  struct gmap *gmap)
 {
 	union pte pte = READ_ONCE(*ptep);
+	bool zero = pgste.zero;
 
-	if (!pte.s.pr || (pte.h.p && !pte.s.sd))
+	if ((pte.h.p || pte.h.i) && !pte.s.sd)
 		return pgste;
 
 	/*
@@ -593,9 +594,11 @@ static union pgste __pte_test_and_clear_softdirty(union pte *ptep, union pgste p
 	 * running, do not reset the protection, leave it marked as dirty.
 	 */
 	if (!pgste.prefix_notif || gmap_mkold_prefix(gmap, gfn, gfn + 1)) {
-		pte.h.p = 1;
+		if (!pte.h.i)
+			pte.h.p = 1;
 		pte.s.sd = 0;
 		pgste = gmap_ptep_xchg(gmap, ptep, pte, pgste, gfn);
+		pgste.zero = zero;
 	}
 
 	mark_page_dirty(gmap->kvm, gfn);
@@ -625,9 +628,9 @@ static long _crste_test_and_clear_softdirty(union crste *table, gfn_t gfn, gfn_t
 		return 1;
 	do {
 		crste = READ_ONCE(*table);
-		if (!crste.h.fc)
+		if (!crste.h.fc && !crste.h.i)
 			return 0;
-		if (crste.h.p && !crste.s.fc1.sd)
+		if ((crste.h.p || crste.h.i) && !crste.s.fc1.sd)
 			return 0;
 
 		/*
@@ -635,10 +638,11 @@ static long _crste_test_and_clear_softdirty(union crste *table, gfn_t gfn, gfn_t
 		 * currently running, do not reset the protection, leave it marked as
 		 * dirty.
 		 */
-		if (crste.s.fc1.prefix_notif && !gmap_mkold_prefix(gmap, gfn, end))
+		if (crste.h.fc && crste.s.fc1.prefix_notif && !gmap_mkold_prefix(gmap, gfn, end))
 			break;
 		new = crste;
-		new.h.p = 1;
+		if (!crste.h.i)
+			new.h.p = 1;
 		new.s.fc1.sd = 0;
 	} while (!gmap_crstep_xchg_atomic(gmap, table, crste, new, gfn));
 
-- 
2.56.1

