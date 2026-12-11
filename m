Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998764;
	b=1nvNA0BugUHg15Z3LrKU5wDwlW6UGghYYeEowYetmrZjqNnIrDLcQv/31w1psfWodZJc
	 eFB5d+rgpYRmARM1a002kkw8npFGoGfONvpsDkBDby5aTjYuet5d64afADt8flayZrWLj
	 ApkEUnOFTqfngVM9QwD8T5E7mSIdA5H3zrZgmB9vXz2D/XNseJYW+01xPKqizpA8w+yyA
	 VKBjnzVAx54lIHxfTyF4KTttYSxG/z3MkB1xWozuazW0QuI1SS/RTtsGO3CCB51Ljr9/9
	 tGnIf2xjlk/s46Ciu/kaNpCv7MB1Wfx4/6fZh/wVCDpLv3v6dYMN2zG09HknHYhKv3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998764;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GLARIOiKH3C0CBq4KZ8xlna6dyEqcRPpbr+9ZEuZeJQ=;
	b=cIEgxduteFlo0eCViRTPR7sKOqCTLC2/qOzuFTdIlavifjnOc3uh1Tk9P4f+f24QMiXw
	 zXO3O2JaE+v5L3xUMgbfdyQMIq5TJLki00u9yFNPExfZ90Qzb1Nqza8mZXPCHbaKD9RNH
	 Kl+griE0kHKeidhCODaut+bbY/K4y0TJtOW/9/yMh4K4RQ5EeXxcpgGvJKDifSu7rqZiJ
	 o0Gfsa1dqBcCNyqgZ7Pk2RNjU/2dNqcbH0HMiNik5JBlwWspP5VegG25Xym41RhstV2rr
	 1dXGI7afpLaJEeGvxNLXejVKNGTdRxHX7AT282KX5OB9RiHYy3K6D8Jkf/sofqG7ugA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dDQeL5nn;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 686C3606A31A;
	Fri, 11 Dec 2026 14:19:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 686C3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dDQeL5nn
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB90ImY946835;
	Fri, 11 Dec 2026 14:19:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=GLARIOiKH3C0CBq4K
	Z8xlna6dyEqcRPpbr+9ZEuZeJQ=; b=dDQeL5nnGx1ZB04FWIn5X7m2ADtyYhaxO
	tQ7McpKb8Zp+Wvz0cy5C4UINLFL7g5r+wRbP2hTg2fmGjiD/EDbUcGsh23UhJEhN
	hpLpRzrSq054xLc6WO3QsUztFJ1lz/GiioDc97onJojoNEJmsWwSuo52TXiqNpc2
	caP/rrif8L1L1ER5Qn88UUYTnJAE0mS1CD7Q0/q4qgQTeOVLLP7N3mSJ3BWdU26i
	vmhnh8trZzUP+/4Laj9xkSIeXxFLkRdiEVR1FZwSmXUfEQSakcEBUW6xHDtMgp3C
	/6lmI0ebWg3KipRllAV3au/l6RW954CwtOJIJFMhx+qnsyVXjQ2yg==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qupp0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 14:19:21 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBE0HLM1361334;
	Fri, 11 Dec 2026 14:19:21 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfjxuy5q6-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 14:19:21 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BBEJKQQ656074
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 11 Dec 2026 14:19:20 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E35AA5805D;
	Fri, 11 Dec 2026 14:19:19 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id ABAB45805C;
	Fri, 11 Dec 2026 14:19:17 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 11 Dec 2026 14:19:17 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, david@kernel.org, frankja@linux.ibm.com,
        borntraeger@de.ibm.com, nrb@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com, schlameuss@linux.ibm.com
Subject: [PATCH v2 2/6] KVM: s390: Return proper error if kvm_s390_fixup_prefix() fails
Date: Fri, 11 Dec 2026 15:19:07 +0100
Message-ID: <20261211141911.286908-3-imbrenda@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: HTTo2R3GCZQ3AXqTE3JJXOfuO4FMxZTZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX9PMvLNNMwY7D
 Pvbe08oKox/IHgCz20QmcpPM3H1QDXlIzfqXhMn+rIduGWl8CG1Jz/wHQvWUF5+Yh1YaYt1fJia
 WgyIK5ytsRPu5dtguR24dLsvhbG9aCqZrQ0ZlBgv7jCMQzuz8WPr6cGfdVocs/VcDKVM83/yJ//
 VdaigX19Yk4efSBKB8xxw655otDmz3t2IQ92fUk9fG24B+Q368spG6KhlGDzTeiLk6nfYXLoVUo
 OCSrdwbr1O+aBwrYvz/CyI4Fbt8/G2yiZVM3Pdj78cTmVfyhuPrsDQmy0STndMfaI0u/PczmZ3N
 E044T82jYbb68Kpr75Eq+gFeNiFuBF8XgzDPaN1JDay5eE5XOiH1CzKFIjfoCq77yHAXlGcUEwF
 247B6m01i4D2P3AO2sCSLMqPzAjLFRlnpeVDzTMlbX9uz+4ZNJloAXDwHAKgih28D2myrzpn1NH
 dJBLQJ5AsWs2D8cVx3g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX2aGCJ7myJ0OS
 FKLycXx4GyU+tIJTVNuIQAK6q6KhiMuuCm/nDIQF1hk8LhQhZmpR4FDKGWtUCmpN70Ii+EhtRRJ
 mDOmRFC1v0qr3ekLaZeP4I/3uPSgjtM=
X-Proofpoint-GUID: HTTo2R3GCZQ3AXqTE3JJXOfuO4FMxZTZ
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b1c0669 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=Y-w8PQXEj7W5pIDz7D8A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110055

If kvm_s390_fixup_prefix() fails with a PIC code (positive value), do
not leak it to userspace. Instead, return -EFAULT.

This will probably kill the guest, but it's the only reasonable thing
to do if the prefix cannot be mapped, since the CPU can't run anymore.

Such an error is only possible if userspace does unwise things with its
memory mappings and/or memslots.

Fixes: e38c884df921 ("KVM: s390: Switch to new gmap")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
Reviewed-by: Christian Borntraeger <borntraeger@linux.ibm.com>
---
 arch/s390/kvm/s390/s390.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/s390/kvm/s390/s390.c b/arch/s390/kvm/s390/s390.c
index dcb4446301a2..a18a40631a8f 100644
--- a/arch/s390/kvm/s390/s390.c
+++ b/arch/s390/kvm/s390/s390.c
@@ -4349,7 +4349,7 @@ static int kvm_s390_handle_requests(struct kvm_vcpu *vcpu)
 		rc = kvm_s390_fixup_prefix(vcpu);
 		if (rc) {
 			kvm_make_request(KVM_REQ_REFRESH_GUEST_PREFIX, vcpu);
-			return rc;
+			return rc > 0 ? -EFAULT : rc;
 		}
 		goto retry;
 	}
-- 
2.56.1

