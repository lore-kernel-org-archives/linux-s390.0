Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921702;
	b=rU9+axpcG+oCC6jA5O0aQE2kldgPe1I86YU4oNQZUMWF4MagXoiMXzYH1NIg6EYATS4i
	 YLJG2B4Yryd7NziJLmHV9AERH2LaLXEbPALtWcW1g+RszmUQemrkpq6J+gUwLgarH0dKF
	 Pb0EkT01fwRQKcLEL7LO8RbLHue1J82QT7cEdYqGyfJWE0c93wzBQtGl+dQfcI85Q2ktv
	 fFrE8FdgZ9sWJ4PoNFpjQ2cJpRNO98r8wNOEiAbuzMQ06HUZsdmGDznutDqotm7Zws+Sa
	 9ZDxR9LIBjuU7TRACtCmoC7gJnlvSkoT64rWZuMGXBTt75ip+EGstAFfijn6l87ZzsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921702;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FZ5SUlig3bXfDbbVYy16bvk1Zb5VVoaPOXMUCORLlZg=;
	b=v69RGayucc/JY57MH9sfIBk8ipXekfPgwcO/sgEIWAGjMHSM5tVwJmaBPVzQX6g3voUs
	 exYM4h8+Kg9OKRZDDG7CSHLfZOV1G3/E2Cm27qvVktwoxCrsIbdnM6DroRrXZmDAodZFs
	 pHYYvYhRD8m4z5IVMpI9MkgnK1zYHmPhtBekfPYihn2tyzr93NHh6VdTSZtrD10P/2v+J
	 SrKZALr2/dH4VcZ9Gt0hjtq5ekrp2uMrDQ5e5e3rAO8pMC6wGymE8XAlspYBGv4OM5M8q
	 s2Ur4JdMsW+5AEuKDHQqFQnBVKbpDHyT3dpAQIRYolNw4WBSPNUSopdJE8Zlu/Snb2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=SjLTJKuk;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B8C5606A68B;
	Thu, 10 Dec 2026 16:55:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B8C5606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=SjLTJKuk
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BACWEiT2219686;
	Thu, 10 Dec 2026 16:54:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=FZ5SUlig3bXfDbbVY
	y16bvk1Zb5VVoaPOXMUCORLlZg=; b=SjLTJKukY14/t+RST6JAdaMgutge9+Lq3
	oAOZHr7SC7R9xYJ2xc8SyDAkRvEQN2j9TX5rZZKocXHOsRzwh63KUmdTpHE1+3mf
	TTFjD35pF0vB26yuHUk0Fo1fDRHUSeYAAChAq17DcljG7qs0DtP4v8YCm94wqEvb
	elboH5h1jPqT6YwGLWq4gt5h2aYtsblv4YjH4KzpPvur3+pFHo9m05whGTd0u4K4
	6aQzBBE0DAAhcNjUG3HHN7e+frFYo6cy0tlTJ+suFSHino7vUHvafuqcWxAyKlT3
	gShQfjuogf8jyo/8lFjsW9iymi5QAEIwICrCjRBeeeieOwfv18AGg==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7y6k1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 16:54:49 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAFvr9d655963;
	Thu, 10 Dec 2026 16:54:49 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jes84r1vw-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 16:54:49 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com [10.241.53.104])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BAGrrxA8454686
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 16:53:53 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B1B6D5805D;
	Thu, 10 Dec 2026 16:54:46 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8C20C58065;
	Thu, 10 Dec 2026 16:54:43 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 16:54:43 +0000 (GMT)
From: Jens Remus <jremus@linux.ibm.com>
To: Ian Rogers <irogers@google.com>, Josh Poimboeuf <jpoimboe@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>
Cc: Jens Remus <jremus@linux.ibm.com>, linux-kernel@vger.kernel.org,
        linux-s390@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
        linux-perf-users@vger.kernel.org, Heiko Carstens <hca@linux.ibm.com>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Ilya Leoshkevich <iii@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Peter Zijlstra <peterz@infradead.org>,
        Dylan Hatch <dylanbhatch@google.com>,
        Arnaldo Carvalho de Melo <acme@kernel.org>,
        Namhyung Kim <namhyung@kernel.org>, Weinan Liu <wnliu@google.com>,
        Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
        Arnd Bergmann <arnd@arndb.de>, Indu Bhagat <ibhagatgnu@gmail.com>
Subject: [RFC PATCH v1 06/10] s390/vdso: Keep function symbols in vDSO
Date: Thu, 10 Dec 2026 17:54:27 +0100
Message-ID: <20261210165420.4052566-18-jremus@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210165420.4052566-12-jremus@linux.ibm.com>
References: <20261210165420.4052566-12-jremus@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX+4X1k9RQtI2S
 LU1/+CRAJkMsBexODvJ7RJ+sGQQK0DrnP6V7ULTDDM3A8cRZZP+lcGJkBmSNctjDdxeEWWg8okz
 ybq+kTQVyVVN6HOeTOaqxoW5eegbiv1esSGwVAradRgSko97pkkTEbs9nR1+2gcvCyc8ho47Rxr
 swCdLm64nuXS/CDehdN01L04jGNs0YzUpEnhkYXn6ZYSIF7vW/0ybuwUMIevTRc+OeyWCzD8PKw
 An4e/bcN0Iqa1/5345yH0LfX13pnq1atcmunbbq0hSZ1JMk4nWgI4pBOnxjbrEOmsOLGqCV9ms2
 XEyRVLuokipeJjDpeqnd0T4FkIFXZFXMRx8wNokcKruRLrd0kuShDx9a9Q98SQ80/fddlvh5N6F
 ZYeACQvr4kI+OMJUn3CtjGxuz50bS+mQ87NhiYc6A4JZT8y3jrBoC1P+7r160TEFWmEt03rn+P0
 ng1iK4yo5wHZzJOVPqw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX3M3x6DKxAwlm
 7t+cmWtYAuwKZWQVOQANkN+hOHVTHOy+AeLzIxF7TUVzHA8ipg6Qvy0IWSjiWlC/Pn3WR+Sbf+h
 aKgpJ/xHmbu2kQTKUdTHDKYo0fb+keM=
X-Proofpoint-GUID: cr2lGMkEW-iokcTXWsAmHYoTbRTVIfRe
X-Proofpoint-ORIG-GUID: liUduuvO6cATRQr1YRH6CB0y2iXKbSbs
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b1ad95a cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=GEqQ1zfKyO1VufLtRa8A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1011 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100065

Keep all function symbols in the vDSO .symtab for stack trace purposes.
This enables a stack tracer, such as perf, to lookup these function
symbols in addition to those already exported in vDSO .dynsym.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
---
 arch/s390/kernel/vdso/Makefile | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/s390/kernel/vdso/Makefile b/arch/s390/kernel/vdso/Makefile
index 54bcf2984ca1..c8a1760d662a 100644
--- a/arch/s390/kernel/vdso/Makefile
+++ b/arch/s390/kernel/vdso/Makefile
@@ -52,7 +52,7 @@ $(obj)/vdso.so.dbg: $(obj)/vdso.lds $(obj-vdso) $(obj-cvdso) FORCE
 	$(call if_changed,vdso_and_check)
 
 # strip rule for the .so file
-$(obj)/%.so: OBJCOPYFLAGS := -S
+$(obj)/%.so: OBJCOPYFLAGS := -g
 $(obj)/%.so: $(obj)/%.so.dbg FORCE
 	$(call if_changed,objcopy)
 
-- 
2.53.0

