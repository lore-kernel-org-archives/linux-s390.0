Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214347;
	b=AAc+0rLyueGe/TDF/8+yWNrMEFXt8NqIKRiTXUzNNGtdO8z5KwQeg0LNFYAoCoOCjTgC
	 usT74ig3NGZut0oq8MkjcJeIsGiwpJBnT4WC8GsEoITdItQ4iN1rsN5UOUKUlXrXcLeyP
	 6XuHkvygSKh0dr71qNJQ1CvJmU2/J9T5DdNl2G11e0Wnv7cD0EqWhD2tiHDSEtauhjatZ
	 9kmdoDYGLgeA8nMqYCxSx/h2XV2qeTpP7P2/5Xv8vhZ8S5iL+ukspDtC7pmC45yLFPfkr
	 qkNFqPCSR99Xnioqm6AnPiJwlpRi6E+FKvky9PNcLee0QgIFb7UDloqAvN8rY9k2QlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214347;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=skV42g1XrOMIV4r4kUgaf3CUu01or/cbYTtIh6nqTrs=;
	b=wXUULRxF1TD8G/7dWylyMqQD9Ay/RgJ1ROw92z7ISUex1UHstsk1FVuZwwkFGF6KEqtf
	 VENjmQ4BXPGxskMMjYh4xlpGTAl1dLp5mY59ZvmtdMBOJdXc50aOgdTjOOKERaLwyqGBQ
	 R6H162vvJ01q+fFLQEL8acNoXchjmDYD3jHWYrgQZ0RFVh9tl27JjLEnPbkWZY2mrFUK8
	 7NabqjrIf+sytcQoi0w0zPEPGR907nXryYtFDx8uVuMAZtqqV0nJbihd8gn2fEhCdChEd
	 +3Zk2P74T8ydmVJDcJ24xdb1v2Gb6CuOmOpPEIdDuVHOPvYB41pLSOZzGsPGmdTnkZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Ofs9RFKz;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38747606A31A;
	Wed,  2 Dec 2026 12:25:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38747606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Ofs9RFKz
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2AM38m3160433;
	Wed, 2 Dec 2026 12:25:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=skV42g1XrOMIV4r4k
	Ugaf3CUu01or/cbYTtIh6nqTrs=; b=Ofs9RFKzR6NnKJxUlNxWzt4QXbJRGTkw/
	JS/iLMZLNb9T2a9utm25azzKacHOtB/UqfZByencf0Zbq2xta8JZe6J5Fja10r5+
	W6MCyfKLpSxn9mJPyz4hzaZFPV+HsQnA8Ms26jKLXmHJBgkwEbnystMdXm5hkMe1
	fPp1ykzBkDEdjLTF4qsH/atGsNSB6O8vPMe3V8/hyzCe7K1jdFQwygX1wfCOJFsW
	jr2oeK3eSWTHwvwFP03Kv6UsWrFwS0zZu/DF1efvWDfWUiAq8U3jP0UbUNTW5Szc
	Su05WOEYyATHzsTB/VXN/B6dE0zTjpdCVJnEm7HSZo5Px8p5HNDRw==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7nchsjty-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 12:25:24 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2BUuv42046259;
	Wed, 2 Dec 2026 12:25:24 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jaajs9r0h-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 12:25:24 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B2CPN9N23200426
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 12:25:23 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2F0725803F;
	Wed,  2 Dec 2026 12:25:23 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 98C0F58055;
	Wed,  2 Dec 2026 12:25:20 +0000 (GMT)
Received: from li-7897874c-2179-11b2-a85c-c322b68a81ac.ibm.com.com (unknown [9.111.87.152])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 12:25:20 +0000 (GMT)
From: Janosch Frank <frankja@linux.ibm.com>
To: pbonzini@redhat.com
Cc: kvm@vger.kernel.org, frankja@linux.ibm.com, david@kernel.org,
        borntraeger@linux.ibm.com, cohuck@redhat.com,
        linux-s390@vger.kernel.org, imbrenda@linux.ibm.com,
        Yvan Janssens <yvanj@cyber.gent>, stable@vger.kernel.org
Subject: [GIT PULL 3/4] KVM: s390: vsie: Rewind the PSW of ESA mode guests in the right format
Date: Wed,  2 Dec 2026 13:14:09 +0100
Message-ID: <20261202122437.289764-4-frankja@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202122437.289764-1-frankja@linux.ibm.com>
References: <20261202122437.289764-1-frankja@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfXzLafLsIehfkB
 yOFphHrQHCihwYWdRApJj9XFx2rn+EDMCxg/PX8Stq5Z5r9zmoUJOBwuIhb+z+oKalS1uOSS1fr
 SUDYg2elH6eu9HMAOZR5NFHdp++vGwHCYFo23Q38ZUBqT/BrmdrBTR61lXMMEX+t+tcuIzJiVW4
 5gMJEwhepndJsHAr4fEiNtGzOpuqc2hJj4ZxoO1t5Xn48EMbhUU+8dXv6KaPCSQfnpWMG23yonn
 Tj2uWpvytkF8Te7ajQO5duNQnA2nAxDsrEHrazePltQjctK2IiwQknl80xwGCCwL7dBnsgMS+SY
 Vl9XGWrYefiGYJOkFiXe7/cffl3hKqobSKDtfzG5Xy74vZA1aYrZJ7ReSkI3Y6A/iVB18S4q/6s
 NeZ0wUZZvrpuRPqMZ39YevoIzqkH7HoJ0ZV91LG1cDXlQjAaXzOI+droJiV5VlFMoFwa6deaOwX
 4wdOicWte7wE+wkovlA==
X-Authority-Analysis: v=2.4 cv=Tt5zFzXh c=1 sm=1 tr=0 ts=6b100e34 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=l9r1cnm4-fEY1RtK:21 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=z1rVN1QIY2vfavnEKDcA:9
X-Proofpoint-ORIG-GUID: 21qIScqnGbehyBCOObI4l2wcCjHeDtni
X-Proofpoint-GUID: 21qIScqnGbehyBCOObI4l2wcCjHeDtni
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfX1qlp8mBQ8Zqi
 GwrQqvHLiImj/NkLZ4s8zPD8eEPNBqqS7sfWC/5ABKav7vp+OZcLVor++0IHxNH4SFxv67tnbiT
 +R4cH4MiklB2dGVTzqFcu5PP+EKYQ6I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0 clxscore=1011
 adultscore=0 malwarescore=0 impostorscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020048

From: Yvan Janssens <yvanj@cyber.gent>

ESA-mode guests in vsie have existed since commit b0ad874d9852 ("KVM:
s390: vsie: Allow non-zarch guests"); they use the 8-byte short PSW -
the mask and instruction address share one doubleword.

vsie's PSW rewind originally still changed the second doubleword, which
is unused in ESA mode, so the instruction is skipped instead of
repeated. One visible effect is that the first STFLE after entering SIE
does nothing in a nested guest.

This patch adds a vsie-specific rewind function that handles both
formats; no short-PSW type is introduced - for ESA guests mask and
address are written into the mask field.

Fixes: b0ad874d9852 ("KVM: s390: vsie: Allow non-zarch guests")
Cc: stable@vger.kernel.org # 7.1+
Signed-off-by: Yvan Janssens <yvanj@cyber.gent>
Reviewed-by: Janosch Frank <frankja@linux.ibm.com>
Reviewed-by: Christian Borntraeger <borntraeger@linux.ibm.com>
[frankja@de.ibm.com: Changed commit message as suggested by Christian]
Signed-off-by: Janosch Frank <frankja@linux.ibm.com>
---
 arch/s390/kvm/s390/vsie.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/arch/s390/kvm/s390/vsie.c b/arch/s390/kvm/s390/vsie.c
index e2cb9bd411fd..426724830c58 100644
--- a/arch/s390/kvm/s390/vsie.c
+++ b/arch/s390/kvm/s390/vsie.c
@@ -958,6 +958,20 @@ static inline void clear_vsie_icpt(struct vsie_page *vsie_page)
 	vsie_page->scb_s.icptcode = 0;
 }
 
+static void vsie_rewind_psw(struct kvm_s390_sie_block *scb, int ilen)
+{
+	u64 addr_mask;
+
+	if (atomic_read(&scb->cpuflags) & CPUSTAT_ZARCH) {
+		scb->gpsw.addr = __rewind_psw(scb->gpsw, ilen);
+		return;
+	}
+	/* ESA short PSW: mask and address both live in gpsw.mask */
+	addr_mask = scb->gpsw.mask & PSW32_ADDR_AMODE ? PSW32_ADDR_INSN : 0x00ffffffUL;
+	scb->gpsw.mask = (scb->gpsw.mask & ~PSW32_ADDR_INSN) |
+			 ((scb->gpsw.mask - ilen) & addr_mask);
+}
+
 /* rewind the psw and clear the vsie icpt, so we can retry execution */
 static void retry_vsie_icpt(struct vsie_page *vsie_page)
 {
@@ -970,7 +984,7 @@ static void retry_vsie_icpt(struct vsie_page *vsie_page)
 		if (!ilen)
 			ilen = 4;
 	}
-	scb_s->gpsw.addr = __rewind_psw(scb_s->gpsw, ilen);
+	vsie_rewind_psw(scb_s, ilen);
 	clear_vsie_icpt(vsie_page);
 }
 
@@ -1423,7 +1437,7 @@ static int vsie_run(struct kvm_vcpu *vcpu, struct vsie_page *vsie_page)
 		scb_s->icptcode = ICPT_PROGI;
 		scb_s->iprcc = PGM_ADDRESSING;
 		scb_s->pgmilc = 4;
-		scb_s->gpsw.addr = __rewind_psw(scb_s->gpsw, 4);
+		vsie_rewind_psw(scb_s, 4);
 		rc = 1;
 	}
 	return rc;
-- 
2.56.1

