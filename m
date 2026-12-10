Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908302;
	b=bxfFFP4yVchJ2ln7Xe00vsmSXP4zojQ26oGTf57aiC+bNNdwvLM53CjmpLitNsmP6gLa
	 iT8UBFE7HIXE2ZcDs9zB5UAC/15yNDZwnvSlMyQIZi3K2QgRK8JP1Wfy7bX3U8HlUi27p
	 fvr3o55Aez780/VebYUouJ96XHSwnUukdXd5wo3wIYnrlbRRUA0l4fu33t9d1/NmhFyex
	 tEvzU5p4X3X5gbppXxQtVf6v8cyNwaSUY3kNAhuvWgrW05qw6B+NIC7Gic/ed5l7mxjL4
	 hrgzivWz+jLh1m/SfOgctHp/JCEGIWI2fC+VmT4/+SwxrRUSZVfTNrYhEHtM/PskQDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908302;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hJ8JG4QyYgKBKn1Uk6hr3Pk2qINP9LTY8vibNS3N5DE=;
	b=g81XgRP/d6kon+msCVnokNetJAz6oTzgWafs+gm7QFn+RxFVEECADx2ZrK8U0ieUviOn
	 /t54WJxrB6t61ZgXVXgFnN7dlEJmmgcIl4xaPiA+LCv5JoQ9A4M9niezl2EuNz+80R23s
	 M3R3tzNt5J6N30AOYZkvgLL0o1iXRyuIHV9BQS9La++1Ae8xWnt4ai6iCdctyxKfwCrtX
	 NoAniQt4Uu+MTE4CNcmW7hTJkQpRM0fqx+ZAGoCK4CJFsZHtVWCBwzu5tIcI1H+RdNNDm
	 GxR2gF55CmB9TSco1oR+vNe9RSaJ4y6GGIRdTGKXplgXA00Rtv5joCbRU569eayZb4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="bgnI/0bO";
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCEFE606A327;
	Thu, 10 Dec 2026 13:11:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCEFE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=bgnI/0bO
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA4xEpg073594;
	Thu, 10 Dec 2026 13:11:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=hJ8JG4QyYgKBKn1Uk6hr3Pk2qINP9LTY8vibNS3N5
	DE=; b=bgnI/0bOs9girMUQflPxKc/nXMEOeNbS49RX1ZKqi/SziyYg5tA6Wrwg8
	Z05+2ATm2ikepnd2vhyrWbaMHUexlTf24v/dlVcC2bXUsAH2d5PTc4EHv1O0Wn1n
	EQPUpftD0Tkex3DFkiWJAawVABsVy5wH+/rEmF16qrwqQKO9ypmWJHJbj8lwSUhK
	pRF/RNcvK3f5EyTsNzf4lEzGAM0nG+bS45VFZwFRz4VHRU/VLXhSoSNKXkDlq1Gj
	1op0kNmQp042Vm6+9cPO1M8ZBmJXVqwduk8TyzzL5ffyLHklF0mQc1pNi9eAmu6Y
	pGi1zKMaMQvTB8e1Xnf23r/Kpr1vg==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca43hdmd-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 13:11:34 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAC5ZnL655957;
	Thu, 10 Dec 2026 13:11:33 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jes84q7xy-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 13:11:33 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BADBW5a15598294
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 13:11:32 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C0D5A58067;
	Thu, 10 Dec 2026 13:11:32 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B47F45805E;
	Thu, 10 Dec 2026 13:11:30 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 13:11:30 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, david@kernel.org, frankja@linux.ibm.com,
        borntraeger@de.ibm.com, nrb@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com, schlameuss@linux.ibm.com
Subject: [PATCH v1 1/1] KVM: s390: Fix stale comments
Date: Thu, 10 Dec 2026 14:11:29 +0100
Message-ID: <20261210131129.179894-1-imbrenda@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1MSBTYWx0ZWRfX/pT1GDaJD10x
 RE4lENFlrwyHJGWXyGJ05dV9YVfW85xL2FnOl4wRKHNlW9GznKEZVPSW2bcRgaqg/3yaoUtISL6
 H2OSsp2K8Ar87wgD5sEkPryHy074csEeyf8a3zBJ1mD1TKgiBYa9GOqBRDPW9P1+SRpkrNofb38
 gqETK04uxo6xYstmrmepNquVKm7wrZnk3T1fioVje5RWiUF7V6a25AlhT/n+YZnL4JyXLBq9HqE
 II5ksZp4mL1zRLI0N6u4tnTGFQDqko1WtR1GT5PjnIgDC8uu3g07vLoYWTKZEZvPOMbDcxon7TR
 C5d8jW4MBc3c6acOLQoJxzuts5UK5irXOETE6VCP+6n0LZrBwsSL0tZzWGZfHRFLMoG74l2mUvf
 hUYbkjmbOzk+8szRubbjRVWZ0rQtgBLLCtEp1S1Fcrcfoz92HrXkKlU1n2nPNyJrm8+6jGF1QL/
 SOTzZkh+G1JxsD/UxgA==
X-Proofpoint-GUID: p47Qd7kv-4kY4s-NKf57b_ytl0aYj1pD
X-Proofpoint-ORIG-GUID: p47Qd7kv-4kY4s-NKf57b_ytl0aYj1pD
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b1aa506 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=J4pnePy_HasKWr5DlQAA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1MSBTYWx0ZWRfX8XUa6Qlt+ErW
 o/E3MVxvibc5AeWNA1qcv0kz0y0wq6nDhC5pCB9YCcbN06rc+TXniPA+j5X1RP8fau5Lj3RDJT8
 OgI6OQVV9H078jh/rhB7foQinHgDeto=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100051

Fix some stale comments related to the CMM flag.

Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
---
 arch/s390/kvm/gmap/dat.c  | 2 +-
 arch/s390/kvm/s390/s390.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/s390/kvm/gmap/dat.c b/arch/s390/kvm/gmap/dat.c
index 7a25e41a1423..d27175eaa84c 100644
--- a/arch/s390/kvm/gmap/dat.c
+++ b/arch/s390/kvm/gmap/dat.c
@@ -1299,7 +1299,7 @@ static long __dat_set_cmma_pte(union pte *ptep, gfn_t gfn, gfn_t next, struct da
  *
  * This function sets the CMMA attributes for the given pages. If the input
  * buffer has zero length, no action is taken, otherwise the attributes are
- * set and the mm->context.uses_cmm flag is set.
+ * set.
  *
  * Each byte in @bits contains new values for bits 32-39 of the PGSTE.
  * Currently, only the fields NT and US are applied.
diff --git a/arch/s390/kvm/s390/s390.c b/arch/s390/kvm/s390/s390.c
index 09632d31d81b..40b70db2ca10 100644
--- a/arch/s390/kvm/s390/s390.c
+++ b/arch/s390/kvm/s390/s390.c
@@ -2317,7 +2317,7 @@ static int kvm_s390_get_cmma_bits(struct kvm *kvm,
 /*
  * This function sets the CMMA attributes for the given pages. If the input
  * buffer has zero length, no action is taken, otherwise the attributes are
- * set and the mm->context.uses_cmm flag is set.
+ * set and the GMAP_FLAG_USES_CMM flag is set in kvm->arch.gmap->flags.
  */
 static int kvm_s390_set_cmma_bits(struct kvm *kvm,
 				  const struct kvm_s390_cmma_log *args)
-- 
2.56.1

