Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796237446;
	b=h+0qkPrfC4tcK4KbEduE/qcH5Ex51L7C2XCGSKyY7yoHQjjgSspyCQGcozkGs3LOIwGg
	 quduTm7QvWgozFZowUT88B8Y6StY+kYIG8bmWB5fTgkn15PTNVJ67SENDzKWLfjsdoyJt
	 XrFqNh3/Y2L/zhxMX2XPqomwyXoAXtduW43V5RTIfpJ25C4/Sri0SLNaC6pb51b48VvhL
	 R6yt+XCjA5o6C53tEL9SsgTOoZZKSAflNdzGbwRwtXnVZU2JGAzgCREGj+QFeikKKV3Z2
	 gnG4Ish9kIIzEdlV5jJKvDoLrvZ1aS9sCj6N3SdcyN26/xMlU1DqNchzPI+D6SGn6nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796237446;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=c4v3JnNeBONSDcpYzf90FgoN7NQ43OTJYdlMzmZyt+U=;
	b=LIf1rclD+8w+W2EC8u+jjZR7P2osfR6r03tvhl8rW8aWOrgcbwXGu/u78weMozGS3XIA
	 ueTiPZ/TmrInkXJx0XCejDLCr/QzwN/3hLS8rnohjVant6ICo0SJwpRUGbtO930wrNCAF
	 h6KjDdfGnQjEZzntVWymI/idfJXGLe82A+1p93Fgn5/n1S4hzXnAlsI7V+182GFHwdU4x
	 kH0B+BHLPEbAFYKppr/FLFAsGOCeDqNY999R5TiUA+0PS11IAA8/hfNfD08nxjrVsDZ/D
	 dzdjANgFP1kQ1CKvhdayWzEbYM79Hdx3bk3xaXGi74COf5rILEk8Dc+JtMULzwqYs8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QAB+sUqZ;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A14E606A6A5;
	Wed,  2 Dec 2026 18:50:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A14E606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QAB+sUqZ
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2I5Ss74115015;
	Wed, 2 Dec 2026 18:50:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=c4v3JnNeBONSDcpYz
	f90FgoN7NQ43OTJYdlMzmZyt+U=; b=QAB+sUqZsHalk1fsIlpUc8Th2yqWMMHhM
	Si+OoOD+GadTmaB0HEw0UnEteSld+Jynh2Ja6Y4X8FYRMxfxSKiwoGs5Ox095cn5
	EH+lmG3TaVKZw6+oZ18/RgRpTPhav/4RaMN2XvYuwj/Fpb/M+/dKO6XN8+brO8On
	iM2jJ8Wnq6UJP4hmUIGXPKp/s5mlwTPChqMfXKYsKlGZCCbp5C11c1ZKQc57HO2B
	eLfHQD752x8hpLjaAPN3XbvRHod0CbBABacQwsntT9zoZpaE3LUI03yHW1SzWjSi
	ljnWTTY/WszqnS5ldLTCb4iEnMWAp/LVeIjct7HSjsYhn956AR7nQ==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7nchu97e-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 18:50:26 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2I7ShY2383278;
	Wed, 2 Dec 2026 18:50:25 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4ja0pq5avb-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 18:50:25 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com [10.20.54.103])
	by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B2IoLwE46006640
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 18:50:22 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D5F8B2004D;
	Wed,  2 Dec 2026 18:50:21 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B540E2004B;
	Wed,  2 Dec 2026 18:50:21 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 18:50:21 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, borntraeger@de.ibm.com, frankja@linux.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, schlameuss@linux.ibm.com,
        gra@linux.ibm.com, seiden@linux.ibm.com
Subject: [PATCH v2 04/12] KVM: s390: Fix dat_entry_walk() with DAT_WALK_CONTINUE
Date: Wed,  2 Dec 2026 19:50:12 +0100
Message-ID: <20261202185020.241132-5-imbrenda@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202185020.241132-1-imbrenda@linux.ibm.com>
References: <20261202185020.241132-1-imbrenda@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3NCBTYWx0ZWRfX5Scw5yhtcg35
 QX1UxcUaVRyuWpKvOHPhXoXZcjcO+4l6BMEaf6OMqbCSFlxGBLy7ghMEFGNOwzgRq/M1Ccwd60u
 kP+AyGiqk0c41Msb0RY0Gl3qWLZWrLfxEsd5jHc24FYQlqVh+bwZiUlSMF/BwDo48Bu5ky2jpp2
 Siq3VIfduEnAQppmprcX3f6KVtFTgKv+flRiHdgpuFnXK3T1l8E2HbYOLVN1X/Mrpu8B+6NugtF
 gLVgnGlNdNrVgh0dTeTIr7oi6e1Np/lIQnhZKGndABhHebesRmxf5e+r14tsNv9dG1oWv+FLClT
 qEysZNuxvRhuA6ij1ajvTG6OdNB8UyIwqeg3sX13cXpkQvlJ6cBdDTPA7x58DeUIRCJ1Sd+heSM
 z2u91apOPiy5Okh1uxgf/+xUQh5S3t5GYfWHVavsISePoMAVYhj46iPNq4NOnA/TtsRlfIgbdWs
 i/80nPIXlM5zglF9Rug==
X-Authority-Analysis: v=2.4 cv=Tt5zFzXh c=1 sm=1 tr=0 ts=6b106872 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=ZB-jMgGvMHF0BiKFYkIA:9
X-Proofpoint-ORIG-GUID: CxastGS6kH-O2TUuHiEPKxX5dW0nnvtC
X-Proofpoint-GUID: CxastGS6kH-O2TUuHiEPKxX5dW0nnvtC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3NCBTYWx0ZWRfXyF/xBqy6pV/+
 EPC0n9n/B91EIXfN1p+ULNIS+IpIyerork0XwDKWLGZbZg/baiLWri2Go0O+wtwMrcr4ZutOEx3
 VKY8M/qmX3zbqwp+nREEiwbmb0Q3tg4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0 clxscore=1015
 adultscore=0 malwarescore=0 impostorscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020074

When dat_entry_walk() is called specifying the DAT_WALK_CONTINUE flag,
the page table walk continues past the specified level, towards ptes.

If TABLE_TYPE_REGION3 (pud) was specified together with
DAT_WALK_CONTINUE, but the segment table entry (pmd) is invalid or a
large entry, the current code will return a failure, instead of the pmd.

Fix by overriding walk_level with TABLE_TYPE_SEGMENT instead of
TABLE_TYPE_PAGE_TABLE. The code handling segment table entries (pmd)
will correctly handle the situation and continue to ptes if needed.

Fixes: 2db149a0a6c5 ("KVM: s390: KVM page table management functions: walks")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
---
 arch/s390/kvm/gmap/dat.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/s390/kvm/gmap/dat.c b/arch/s390/kvm/gmap/dat.c
index 7a25e41a1423..aee22867309c 100644
--- a/arch/s390/kvm/gmap/dat.c
+++ b/arch/s390/kvm/gmap/dat.c
@@ -425,7 +425,7 @@ int dat_entry_walk(struct kvm_s390_mmu_cache *mc, gfn_t gfn, union asce asce, in
 			return entry.tok.type == _DAT_TOKEN_PIC ? entry.tok.par : -EFAULT;
 		if (walk_level == TABLE_TYPE_REGION3 &&
 		    continue_anyway && !entry.pud.h.fc && !entry.h.i) {
-			walk_level = TABLE_TYPE_PAGE_TABLE;
+			walk_level = TABLE_TYPE_SEGMENT;
 			allocate = false;
 		}
 		if (walk_level == TABLE_TYPE_REGION3 || ((leaf || any) && entry.pud.h.fc))
-- 
2.56.1

