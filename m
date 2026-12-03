Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314534;
	b=jMJnmOGkyYru3K28wRLtej9eEViuOmbvtnAL76E908NpKbF6ROJBH1R3R6z0N3+9c6yr
	 oPBZ8Meb523J4rcVsvuZNH1P19CPPSra9GSkXeWg8AOq2QHzlrup4tsPfLg4MITzpHhb2
	 r8T11YBJOTtW3XCoCmJTGQqmXeaxFMo5JcUeTSwHS1FBbiqNGh6HHsEdmWJI3t/rD5ddL
	 ETR5WjD63Ra4OyCOs8VRxI0JYEt/M39+dumLg5oe6W//NOfmdvPK7ISaDvvu9ST37800d
	 iOPAIrU5wayNQTrpDuhhQCABIWTk5tmMl4olWngBT4OfkZZ/bc7cmQxdPBSooB0mpQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314534;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YefVFiBo6bSDL5hgEf8+QSCx5y+Xce7vbMQPnBajlUY=;
	b=j88MtrsuScYhIfHFuJQ1twkK4MRCExPHJzIC3SwR+cySVY758AHVjEW0NsqCK94oOvCQ
	 CGtZgD2+RAQxDS1oVzR7I42WA1TpRZcUsMwuPWrIx/eACh+xY94buPRaIzQAQF9cEZfRK
	 umXKR/GRCs5TJR0GAaSCoYMyNIK9vFtuigQSEI08HYsekWJgvLc5drLM7H5/9orSMyNF2
	 YdOo/Gq182+j22FsxYZJO8P5AYHfvOM5L6XbovZ6YE5rW/glodyPdaUveXXPn+rDxyrx+
	 8zkvwAH1caQrZTYvoZ5xGEEjeP2i5gN0aSC5HmWMsnE4nQccnO5E7oUlHKxT+tk3uvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="etuVnfo/";
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CFED606A33A;
	Thu,  3 Dec 2026 16:15:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CFED606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=etuVnfo/
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3G4ZbI2208820;
	Thu, 3 Dec 2026 16:15:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=YefVFiBo6bSDL5hgE
	f8+QSCx5y+Xce7vbMQPnBajlUY=; b=etuVnfo/PSiUAUP5k4xHsFTvq9R9GjtU2
	tv0XkHuPI3vM+cl8w4oCG8CAa63l+cNfMvBsM+IHRxEox23T6Qk5Lt4opwpYsVXW
	lYCleoDFcrNsCdFMRHnEVuQdpquVzo2QxEptRkTO/6JmH4RhbfghUIf6B67EIVHz
	DiOPTm+7xJ2gqSu8Fy+SJIIYZl2xjrli7VyIQTFN/HWeqNAFgoA0W3YBeShN5Iqi
	KiVDv1k8K8cEfpZHa8doumnxQsvvdPWr1cgLdfOazSmu/QoAvvoOM81aIIuGznTC
	MJiayDMKgdNMkzikqy2KZ4KDP4Jb47wIoTxSLUFWu7km30pOR59NQ==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pmtfunq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 16:15:32 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Fp7JQ3800151;
	Thu, 3 Dec 2026 16:15:31 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4ja0pq94wk-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 16:15:31 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com [10.20.54.105])
	by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3GFRYA47186368
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 16:15:27 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8EBDB20049;
	Thu,  3 Dec 2026 16:15:27 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6C3E42004D;
	Thu,  3 Dec 2026 16:15:27 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Thu,  3 Dec 2026 16:15:27 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, borntraeger@de.ibm.com, frankja@linux.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, schlameuss@linux.ibm.com,
        gra@linux.ibm.com, seiden@linux.ibm.com
Subject: [PATCH v3 01/12] KVM: s390: ucontrol: Do not mask -ENOMEM when translating
Date: Thu,  3 Dec 2026 17:15:16 +0100
Message-ID: <20261203161527.188235-2-imbrenda@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: o5iSSuYpwzt6D8KsS9s_sExbCtSze9dM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfX+wMFfH5yj9oZ
 PeXwg2bLTcYHXJmUd8rAbtSmrKGly1PviRHj7sr5x3zJwnnkEspZb6Y5/j2W/oIVIQudAOu2kok
 qvmu83mvk878RgcbYPC5MecA9T2kPRmihfDTqjAkxIU0yMZhf2T6FLfAydHK3JX0rYPvDoOyO5u
 +2p1A85nEXz8JC7TnHZ8WTZOORfRRBjHbe8CO8oxzS7YrP27PJqmgz+UVQnz2umV7dU22WY9GDq
 I0gO86iyuE+U8d2TN8AajV1EIyUCi83bpQIlGGoca/K1fut2Eok/dkvOOu9bTw14CrtgVNF/zFg
 vc+bJj0BdpPIf+h597A7Xjk01BAflR/psQJ+DivSLnogtQTCf9ujgVk6vBEMl7FBZq1XlkjV4me
 +uLZq9y+EZuuekIJG38bAiUsOgva9JRC9ZxSldKM60ipuRbNpwHYM9HS3VRb6oEeMNUhyxYK/2M
 fJPXMNxnnrJfI3xCEuw==
X-Proofpoint-GUID: o5iSSuYpwzt6D8KsS9s_sExbCtSze9dM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfXy1njBxhhIFYP
 sP8eUGz2mVy0gKrR/gnjZuPqFusyloZdnGExeMvYbKCDrxIqqIFrxmeQADfzHExkd0ShCVKwGdI
 ce/gKc9BHYxWIfLo4jFugyZNHHak9RI=
X-Authority-Analysis: v=2.4 cv=U9cHnuru c=1 sm=1 tr=0 ts=6b1195a4 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=0Yj4GNeYBWgtlkHHeR8A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 phishscore=0 malwarescore=0 impostorscore=0
 lowpriorityscore=0 clxscore=1015 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030064

Do not mask -ENOMEM or any other error when vcpu_ucontrol_translate()
is called. In case of failure, return the error without masking it to
-EREMOTE.

Fixes: e38c884df921 ("KVM: s390: Switch to new gmap")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
---
 arch/s390/kvm/gmap/gmap.c |  5 ++++-
 arch/s390/kvm/s390/s390.c | 10 ++++++----
 2 files changed, 10 insertions(+), 5 deletions(-)

diff --git a/arch/s390/kvm/gmap/gmap.c b/arch/s390/kvm/gmap/gmap.c
index b9d92bef5459..ef1243ad4e54 100644
--- a/arch/s390/kvm/gmap/gmap.c
+++ b/arch/s390/kvm/gmap/gmap.c
@@ -937,7 +937,10 @@ static int gmap_ucas_translate_simple(struct gmap *gmap, gpa_t *gaddr, union crs
  * This allows ucontrol VMs to use the normal fault resolution path, like
  * normal VMs.
  *
- * Return: %0 in case of success, otherwise %-EREMOTE.
+ * Return:
+ * * %0 in case of success,
+ * * %-ENOMEM if running out of memory,
+ * * otherwise %-EREMOTE.
  */
 int gmap_ucas_translate(struct kvm_s390_mmu_cache *mc, struct gmap *gmap, gpa_t *gaddr)
 {
diff --git a/arch/s390/kvm/s390/s390.c b/arch/s390/kvm/s390/s390.c
index 9900a1a1c148..4ef7ca960b46 100644
--- a/arch/s390/kvm/s390/s390.c
+++ b/arch/s390/kvm/s390/s390.c
@@ -4309,8 +4309,9 @@ static int kvm_s390_fixup_prefix(struct kvm_vcpu *vcpu)
 	gfn_t gfn;
 	int rc;
 
-	if (vcpu_ucontrol_translate(vcpu, &gaddr))
-		return -EREMOTE;
+	rc = vcpu_ucontrol_translate(vcpu, &gaddr);
+	if (rc)
+		return rc;
 	gfn = gpa_to_gfn(gaddr);
 
 	rc = kvm_s390_faultin_gfn_simple(vcpu, NULL, gfn, true);
@@ -4612,8 +4613,9 @@ static int vcpu_dat_fault_handler(struct kvm_vcpu *vcpu, gpa_t gaddr, bool wr)
 	};
 	int rc;
 
-	if (vcpu_ucontrol_translate(vcpu, &gaddr))
-		return -EREMOTE;
+	rc = vcpu_ucontrol_translate(vcpu, &gaddr);
+	if (rc)
+		return rc;
 	f.gfn = gpa_to_gfn(gaddr);
 
 	rc = kvm_s390_faultin_gfn(vcpu, NULL, &f);
-- 
2.56.1

