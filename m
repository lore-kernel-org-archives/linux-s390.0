Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644263;
	b=BWsdfAXvQJNewVvmNzKCmi9WgHvKlGwYyBB1HSxmACE3UIoGXUzxNZ4JGb36SIb9i/X6
	 D6U9vumRTaJEKYVfLguV5g+nlsHDwCQYvsZNPvUAXIzUMD3Gw0QoeiqXBI5y+1Nh8pzpd
	 q09Skb1kumeMap2RS6BxURh/FFEu5g2pFXxDnk+v2TAvxITKm34tjQDTpjv535mBODCsz
	 htErXRbSdPI2lsmHAOFjDBsH3sRWHKhipp5GV2N4bITfHW3+iuQALssfjC103HWeLR/UF
	 dQjgZOIwI7vmkd2lrUlxh/XKcwQUmQ6CkbQ2VDOw8StwrbrRaEti5BU01M14ub0Sj2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644263;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Wu9Bc3aoGnmGVeRgUNe8PVGwRRHjv8UXBWf8RRNW9Bk=;
	b=Bwh4tpOeYSnlfkZQPjmT7rfXqJdgNocQwjMZuQqFKJXExKr9xVN+a8Dsw+/5XwcCvx+k
	 ksCN1kJbL44JWvtOMhCjVxQKMr1UOmqCDDJDfeGzn1StF7GlE3qsdG0KavrbD7djD5uvB
	 7K9eHoiNYWFw/p96uGnmHVnMkw6hzLahaolR+asqoOoyZuywiUubNuZmiXZ9uM7Pmue1L
	 SmepE3awh/3t4Lokn44KJt+9pE+dn+mdb79UdUcKOyWJJYqbDdcjAxt8o1ZM3dQoHKO7+
	 0yEOfXAn9q2yaGdsf+n/3X0NfqrgdoS71eoVbrNF7hBQWwgweYkzxFdFKVE/WdbWuwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=VhIuf6EI;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B2B0606A31F;
	Mon,  7 Dec 2026 11:51:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B2B0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=VhIuf6EI
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AUDOt2048835;
	Mon, 7 Dec 2026 11:51:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=Wu9Bc3aoGnmGVeRgU
	Ne8PVGwRRHjv8UXBWf8RRNW9Bk=; b=VhIuf6EIDbpSMFTT+NOaTcQuwds8CMtBk
	QEzpU0n0gZLG+p3AxYFYDeWBHMqTxJctQJkay9tPiqos96GV0/JmfddoB7H+Oxgs
	viwDupVqbfFeJ6M3+vtme7pTNkvdGiBNzWZBPkcBe/xpxXgJhCxyDSByFIZSTpI/
	r5tS5yaOAWuR8jDS0Oid6DCzplBS4COOdgTae9rpit5zZSKsl9H8vcXCdLkB/5of
	ADoi8NotBU6pE9i8msUBLCD3ob9S6WpcfkVcKtROJLZIP+s4bfbGZ0wvJvHhhPnm
	zFeLa1WgWdDCPeY0JyuLCWVg0a0Vu2jBKDSMR6n7FXvjsHP4UoQQA==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca430jkn-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 11:50:59 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AYJjm3471727;
	Mon, 7 Dec 2026 11:50:58 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxeh4u2p-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 11:50:58 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7Bo4ew26673918
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 11:50:04 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 220555805A;
	Mon,  7 Dec 2026 11:50:57 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B650C58061;
	Mon,  7 Dec 2026 11:50:54 +0000 (GMT)
Received: from li-d98989cc-2c66-11b2-a85c-93ab83b7dd53.ehn-de.ibm.com (unknown [9.68.16.159])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 11:50:54 +0000 (GMT)
From: Christian Borntraeger <borntraeger@linux.ibm.com>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, KVM <kvm@vger.kernel.org>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>, linux-s390@vger.kernel.org,
        Thanos Makatos <thanos.makatos@nutanix.com>,
        Stefan Hajnoczi <stefanha@redhat.com>,
        Halil Pasic <pasic@linux.ibm.com>
Subject: [PATCH 1/2] KVM: selftests: Use UCALL_EXIT_REASON in ioeventfd_posted_write_test
Date: Mon,  7 Dec 2026 12:50:48 +0100
Message-ID: <20261207115051.152083-2-borntraeger@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207115051.152083-1-borntraeger@linux.ibm.com>
References: <20261207115051.152083-1-borntraeger@linux.ibm.com>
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
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNSBTYWx0ZWRfX96o+jeRgoZw5
 vjKKDRGDcSIr2CcxNl92bI4umYhrROZ68PiD8vHcV9qBzk1FEtBxY+KqLtpPsMtZgkIGcwzVxEe
 XsYeye3X+yGTjb26HE/N1/41ZbWz1vcFXXjM6mQYQScVop+LKEprypuo04OMnUJ9QP7nLSEQyy9
 pPpKaAqRFKOJDxCpaG+oQnMDWcZQzQ5+NL6sN/Fyl4J4r2Ee0Z267d7eISybEBvGOSuEPkm9FSC
 dIBgZD3A6PrcJ1+GMN1QdZeqT9t/OacV0tgdZs/4UtbIv9FQXgrq5V8loeVT82/owlYufkjfrpF
 QVYnTPnJeImHjbmhd5i+7vN7qFqLIYt23erI1FAGhFBzdzf/NAz3Bv0pvMwnorHLeFNjyclWwZ1
 +xpwtgzwX0g2CtC4j/BavCTC+MSBsBss8A/aHJYPIfeU8M79UfR4CRRWUGZrwIEONG92nBkn3Km
 M3nhbfa95b9EhgHnaeQ==
X-Proofpoint-GUID: nH83ECgLUyIQbloHwYkNrCtG5OdKihx8
X-Proofpoint-ORIG-GUID: OQWGPl_CjloNmC30CGjhkPfPkGBnxFza
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b169da3 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=64Cc0HZtAAAA:8 a=20KFwNOVAAAA:8 a=VnNF1IyMAAAA:8
 a=9ieEj-yO9jB_EZ_QmvUA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNSBTYWx0ZWRfXycNKbjAf6+wO
 htZn0TINwS0Ncb6VRNfpB7BJDZ6Lw5tadARnzxKHVv6JdMR9T4tP4pC4I2N1+EymtlGF4lflMnH
 Nf0qLyj//Ks/gcS3QABjLmD9BucDXdc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1011 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070035

assert_ucall() requires KVM_EXIT_IO before decoding the ucall, but
KVM_EXIT_IO is the ucall exit reason only on x86. 

Check against the arch's UCALL_EXIT_REASON instead, as guest_print_test
and pre_fault_memory_test do.

Fixes: 31b309f57767 ("KVM: selftests: Add testcases for ioeventfd posted writes")
Cc: Thanos Makatos <thanos.makatos@nutanix.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>
Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>
---
 tools/testing/selftests/kvm/ioeventfd_posted_write_test.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/kvm/ioeventfd_posted_write_test.c b/tools/testing/selftests/kvm/ioeventfd_posted_write_test.c
index a9e44fa62ed85..c7733a9a83b9b 100644
--- a/tools/testing/selftests/kvm/ioeventfd_posted_write_test.c
+++ b/tools/testing/selftests/kvm/ioeventfd_posted_write_test.c
@@ -25,7 +25,7 @@ static void assert_ucall(struct kvm_vcpu *vcpu, uint64_t expected_cmd,
 {
 	struct ucall uc;
 
-	TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_IO);
+	TEST_ASSERT_KVM_EXIT_REASON(vcpu, UCALL_EXIT_REASON);
 
 	switch (get_ucall(vcpu, &uc)) {
 	case UCALL_ABORT:
-- 
2.56.1

