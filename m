Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638027;
	b=NXdShokROZWc5FLLxky2kGVadoKoGvgEYZDVQqc1JWj2bDbrfVdoUQMyRjRZiJl5mFyF
	 cwdvgv3eogN0Vp9VpdACXViwpUP8Yezm9qHkNR/4ZamZp18hKPRrED724N6XMKVzmvlMH
	 nW9ixmIdeU6FsIlQUGxoxB6hXBuUEqoxgxlMpp2HORZzBYaSTMP0tSnLdimzko/j76ewA
	 MfCUenMT619f+6ggSu0lWvnfQatgKBEdlhQ30eFN03UdFpxZvssMvg4gJVheEgrCNOHNf
	 jh0fw1GTe3NAbLcWU7vtC72OnMkIsFmg6aRWLPKpyLRuoIYQoIxuCxWFzu5ujRYWhIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638027;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Y2hvm7wtR5i+wvnrXnlOKr1I+CqGNmwNS2VNQeMWnUc=;
	b=VsZkGV+hjjU1UDHwC9SxhuvmKZEpilTNSs07Iy+ZGs//cGyFDy51CdnpaODgQV8nnI3g
	 2kxmByQ1UPQfAF+ggaMLZoNP7iHJ/RXixRcZdDOAGV+WiCun7flleP/fg8yUvKXTu2xh4
	 xhwY9Hgqhv2an0m/5Tv19nFom6uhYAVG0EXogqcwCgiFBfpS6E2hG5BRQPovf0b9MzGTF
	 O6r4uKBciIS5Ba1iXLp6z4JUGNXBdP53bZGtUG61zSKcIlzquMRA/EM8oqEfdK0eL5NL7
	 E5Q+x5QnBjEyxkJya6f8A3P3XCYqcmM/XeCxd0gD0/sC2Unp5avLv522hfvV6xaV2Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=sOTh4gS3;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F588606A31F;
	Mon,  7 Dec 2026 10:07:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F588606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=sOTh4gS3
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B770rA74038474;
	Mon, 7 Dec 2026 10:07:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=Y2hvm7wtR5i+wvnrX
	nlOKr1I+CqGNmwNS2VNQeMWnUc=; b=sOTh4gS3D1KCFjp94+uLJTLidaV3kH2PT
	IMHoUPQAZwnSCASbfuMOtVYoPu2R8xrFOL4UKKr6xd7ruc264eDPjA+Df23C7v4h
	RNte2CnkNa1y1byi7oPknoqz7+oP/Nvy4epTyE38thn39I72CTBJVL8mqOIaa//3
	O2llGPVepzWi/unV8WOFckNxjNh4V818tYR0bnwyPejuLs1BvuMGbyTzP75Y1YIw
	0Qbc8GAidYGqknbMV8ceZsMyNtuADbjWY/L/kXGaBehqM6N8d5uQkRo6cXm/hKRz
	8DHgiXi6KHEKTY8AmBcFXlQpLK+jX2jQBO56XyVUVvyhVF1qQLswg==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qg6au-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 10:07:04 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76nYT12034935;
	Mon, 7 Dec 2026 10:07:03 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcvxpms76-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 10:07:03 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7A72EV33555198
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 10:07:02 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EA46958063;
	Mon,  7 Dec 2026 10:07:01 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 91EB75804B;
	Mon,  7 Dec 2026 10:07:00 +0000 (GMT)
Received: from b46lp25.lnxne.boe (unknown [9.87.84.240])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 10:07:00 +0000 (GMT)
From: Janosch Frank <frankja@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, imbrenda@linux.ibm.com, thuth@redhat.com,
        nrb@linux.ibm.com, marc@linux.ibm.com
Subject: [kvm-unit-tests PATCH 2/4] s390x: Fix loader script generation for OOT builds
Date: Mon,  7 Dec 2026 10:06:10 +0000
Message-ID: <20261207100640.826596-3-frankja@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207100640.826596-1-frankja@linux.ibm.com>
References: <20261207100640.826596-1-frankja@linux.ibm.com>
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
X-Proofpoint-GUID: rp_xGsHUxyFaMbVkDVjWIHafEMfWQQnM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfXyfQU3gTJV3f4
 FFv+v+lmaF7lsUe9h95DDu+rgYz49ss0SSOHZROsCPGQy8RRoVHIocA3DfbUQecXOorlkdIWCbv
 Yz2cLbSlMRG6xkA7NwwcOYdSAOqMy5wQfh82WP8LYVz8tyM4fMDx+CV+lwictnwtVmxwSXvhZCB
 2OenufOR+MKAHUp1vCZtyyTVkwggoTYP+M8XMFC7Rm8O5rcxAeSXo6Qbkslve0CI3Mkxe1boz9e
 t0Y8fVjSxwvyh25/b1FcJwk6sMVrCk6OHyoO5MC1BuSvecUT8c0e01OfoCUy5JB6nRzrBAK4lwy
 R85159ZgINSFKf61cNo3yTF6DE5NUmAUVW0+N60+elt4D9mcgXFqu/VLc0P3GLL4tPtjW9ydty4
 UfHU5+ZOpGMSkHPUicwZKKFLcpGgIVRdkFT2xjMX6Ll/ugVtRR7ThZG17iPC4Bjox6nncAKNuG6
 DLzlDiIfhKtnCRibuYw==
X-Proofpoint-ORIG-GUID: rp_xGsHUxyFaMbVkDVjWIHafEMfWQQnM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfX8CFKa6Tbjzh6
 7npqWG6iw3K0BxELwyleH22EtQ6K2hdjxcQHhoYsxe3cvD1FWbdrItYh6W2I7Yh7/hOXLqJMpDJ
 lJALgpbcXnse7Ru9fC5zsXXTuGbMD2w=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b168548 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=XzWVN9O_686c01k7R3IA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070029

Since we're generating the loader script it's located in SNIPPET_DIR,
not SNIPPET_SRC_DIR.

Signed-off-by: Janosch Frank <frankja@linux.ibm.com>
---
 s390x/snippets/Makefile | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/s390x/snippets/Makefile b/s390x/snippets/Makefile
index ccadd733..5db4ba41 100644
--- a/s390x/snippets/Makefile
+++ b/s390x/snippets/Makefile
@@ -7,7 +7,7 @@ $(SNIPPET_DIR)/c/%.o: $(SNIPPET_SRC_DIR)/c/%.c $(asm-offsets)
 	$(CC) $(CFLAGS) -c -nostdlib -o $@ $<
 
 $(SNIPPET_DIR)/asm/%.elf: $(SNIPPET_DIR)/asm/%.o $(SNIPPET_DIR)/asm/flat.lds
-	$(CC) $(LDFLAGS) -o $@ -T $(SNIPPET_SRC_DIR)/asm/flat.lds $<
+	$(CC) $(LDFLAGS) -o $@ -T $(SNIPPET_DIR)/asm/flat.lds $<
 
 $(SNIPPET_DIR)/asm/%.gbin: $(SNIPPET_DIR)/asm/%.elf
 	$(OBJCOPY) -O binary -j ".rodata" -j ".lowcore" -j ".text" -j ".data" -j ".bss" --set-section-flags .bss=alloc,load,contents $< $@
-- 
2.53.0

