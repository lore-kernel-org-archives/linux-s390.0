Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245154;
	b=4ZWl0CuAsvmR0Fmp8KYqSOVwj5hev77NjVBbf4POCFBcL8BOK7GQngecBjFYA5blTM5Q
	 zmkmku9uFiR7kZl2KGnPgSPkrbLbyqbA8dTI4ADAnbQt9+PgnZnq/FU2saJitZUt4oba2
	 iwEr4g8pA/H3G/ao9TM2fJSZ+NI68KanWuE+F/Eb4f+zul7xSpH5j6quhdOnBSW54u40o
	 c3N/ScC0DlNUJXWBR8kiQmZCF3lzA8ZLIfQzUoaLAF41rsF2igRPAbjpKMGP0XKThV54U
	 3/RTb7Uak3yA3AJOIOGxFbQFvW1F+ZN8SgU6YTdxnCU7tWUHJoiVYY3QRQTHaHRh44g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245154;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QnpYjIQdPL8zfrHVM0WctqvS5kYUG9uwaBKACINIlm8=;
	b=cmK9Rcx3lCg8z4IOrMbcogQaZeMeSk2zWoq3r9/x58QDdccZS602x9e75sa9RpHdTHhB
	 D/dVQJw+pL6OMtJSncjVqsvfCqc4e6mYpmvI7j2WI97Y5AtkflW8/5cB0uJsp9ujuK3km
	 mFcm3kSP8qQ/zEe/4rAAIfhJVX55+FAQABtwbdqjNgMDm6qoM59Z6aFKPBhQehWrBZE12
	 X3K2hROyYjda3euCxBIJMXGggz8LEXfm2i8YTRMx19jXkQrTBDr5ns/TW6EhJqlQooLuf
	 aNXsLX+/yiv+tDl3vGdwdT9gzSw3woE7XRq9Ki+aCvX+/NbNhAWcteAevT7OO/Na2Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=fx0NPpW+;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F290606A685;
	Mon, 14 Dec 2026 10:45:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F290606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=fx0NPpW+
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7URxR900833;
	Mon, 14 Dec 2026 10:45:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pp1; bh=QnpYjIQdPL8zfrHVM0WctqvS5kYU
	G9uwaBKACINIlm8=; b=fx0NPpW+UgpVrc8D/BWmS4sqZ2tYfEkuHY00CwpBz+uH
	WevKwgd+fKl7V1WiknV3p5AZUQVQS3UEEgdInfASDWJijvUCyNifQ3kNZ/cEeG38
	udVFQCTHuRgHB3l7i0ShPi+3nbQXL1kvZEeZrlssJvmQNskAJZQ+BAzmxLfrfECO
	qb4AwB1nukpZwx/IMdK8zCzuzXkJClQKbg/E3j2B9NVJYzSa2Oc53hC9O6WwTRQB
	wEH3oFmsnkLGStoRGdpMnkiW8HJfGYZU3MZRr2ZD4KAlAc0kxs7b0evx8jGFekDy
	77hlgOBm0sOuICwJsiOr+P9SfgB6pCuKYbe8MlGTSQ==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfw0rfq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 10:45:41 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7YHjM1671473;
	Mon, 14 Dec 2026 10:45:40 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhj3gvf88-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 10:45:40 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BEAjdGu27001434
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 10:45:39 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1AC3558059;
	Mon, 14 Dec 2026 10:45:39 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DA6A75805B;
	Mon, 14 Dec 2026 10:45:35 +0000 (GMT)
Received: from [9.68.17.252] (unknown [9.68.17.252])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 10:45:35 +0000 (GMT)
From: Mete Durlu <meted@linux.ibm.com>
Date: Mon, 14 Dec 2026 11:45:21 +0100
Subject: [PATCH v2] cpu/hotplug: Reject hotplug state changes for
 non-hotpluggable CPUs
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-fix_target_state_hotpluggable-v2-1-df7e4dad4472@linux.ibm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NQQqDMBBFryKzbsQJKqar3qOIRB3jgBpJoljEu
 zf1BF2+B//9Ezw5Jg/P5ARHO3u2SwT5SKAb9WJIcB8ZZCZLlJiLgY8maGcoND7oQM1owzptxuh
 2IoG56lCV1ZBRAbGxOoqDu/+uI4/sg3Wf+27Hn/23vKNAkVclqaEvikqp18TLdqTczmlnZ6iv6
 /oC6vKMjM4AAAA=
X-Change-ID: 20261214-fix_target_state_hotpluggable-149c1968f0e5
To: Thomas Gleixner <tglx@kernel.org>, Peter Zijlstra <peterz@infradead.org>
Cc: Alexander Gordeev <agordeev@linux.ibm.com>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
        Dave Hansen <dave.hansen@linux.intel.com>,
        "H. Peter Anvin" <hpa@zytor.com>,
        Szabina Korbai <szkorbai@linux.ibm.com>, linux-kernel@vger.kernel.org,
        linux-s390@vger.kernel.org, x86@kernel.org,
        Mete Durlu <meted@linux.ibm.com>
X-Mailer: b4 0.14.3
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b1fc8d5 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=umlpnNU4YDgEFAVOk8AA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: M3ZFzD7r1Bh-RoyKZElviIQXnRFEAMYr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MSBTYWx0ZWRfXwktQ35++f2yc
 2mwniENO1KW0bdBIp9EQ/SiYYWMWbtt/apM0ckTMoLRdEhubj3vZtRoPYzgiBU2gTKCDKaI4Vzr
 8IUnKxWK3mqdou2Wwqaod8bLNgebeMw=
X-Proofpoint-GUID: M3ZFzD7r1Bh-RoyKZElviIQXnRFEAMYr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MSBTYWx0ZWRfX8GkBSqsgJNPl
 BxsOa4FaoA4fJYe6/1ooS6suwInA40yRVPQzWmKHeCcJVWepM95TfcaascSfVmKMG4dNbHPOfUe
 Cz/FTMTMLL+IoKfJ8hjfgktDfTiDBGn3uJRFw1CPkvaMX3uXsfxRvZtoRUHWbfkqwdxONWpTCSI
 MHDqYgRNu7yIJfnJyYkveHcjHrKLRkrV3rEfbAaGZFWbmZ+odLY9p7Uqsj4ZYR4S/rMtm36+FRi
 4MSn1/EVfd746crRrQchErSDuzO2ERFdYHa0AwZW2TZ8uqOqHaY3VvvPhGIuRTprAviDLhmnbTs
 d4nUpScq3TpDNXMGzGLY10WLIz2uARyEBl8bUXs2slaMBY/X+0K/6yc+zYX+Wr3SsYdDthAsWaY
 gTT7Pj9pljj7ZVr1kerqlyMswiRCqBvkEOpJ3gxbAkyQ2/t2dX6lk7ETL/BKOJuTSJX1P5IJaFB
 8n9C877LfnMU431Wk8Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140041

The per-CPU hotplug state attributes (state/target/fail) are created for
every registered CPU device, regardless of whether the architecture
marked that CPU as hotpluggable.  While the regular "online" attribute
is only writable for hotpluggable CPUs, target_store() accepts writes
for any registered CPU and invokes cpu_up()/cpu_down() on it, bypassing
the architecture's decision and allowing non-hotpluggable CPUs to be
taken offline or brought online.

Check dev_offline_disabled() in target_store() and reject the write
if the CPU cannot be hotplugged, mirroring the behaviour of the
regular CPU online/offline interface.

Fixes: 757c989b9994 ("cpu/hotplug: Make target state writeable")
Reported-by: Szabina Korbai <szkorbai@linux.ibm.com>
Signed-off-by: Mete Durlu <meted@linux.ibm.com>
---
Changes in v2:
- Replace direct check to dev->hotpluggable with dev_offline_disabled()
  under lock_device_hotplug_sysfs(). [Sashiko]
- Link to v1: https://lore.kernel.org/r/20261214-fix_target_state_hotpluggable-v1-1-486e9fd55899@linux.ibm.com

Architectures can mark a subset of CPUs as non-hotpluggable,
preventing regular hotplug operations involving those CPUs.
In its current state hotplug state attribute "target" does not account
for that criteria and allows non-hotpluggable CPUs to be (un)hotplugged.

Given that CPU 0 is unhotpluggable on both s390 and x86;

$ echo 0 > /sys/devices/system/cpu/cpu0/hotplug/target

On s390 this leads to unexpected memory free operations and dumps stack;

[   48.605747]  [<0000037985f7aca0>] vfree.part.0+0x150/0x2a0
[   48.605749] ([<0000037985f7ac9c>] vfree.part.0+0x14c/0x2a0)
[   48.605750]  [<0000037985bd64ee>] __cpu_die+0x14e/0x1d0
[   48.605753]  [<0000037985c1c4ce>] takedown_cpu+0xee/0x170
[   48.605755]  [<0000037985c1d0dc>] cpuhp_invoke_callback+0x11c/0x510
[   48.605758]  [<0000037985c1d55e>] __cpuhp_invoke_callback_range+0x8e/0x1d0
[   48.605761]  [<0000037986c1902a>] _cpu_down.constprop.0+0x16a/0x4b0
[   48.605763]  [<0000037985c1f322>] __cpu_down_maps_locked+0x32/0x40
[   48.605766]  [<0000037985c3ce3e>] work_for_cpu_fn+0x2e/0x50
[   48.605768]  [<0000037985c41dd0>] process_one_work+0x1d0/0x410
[   48.605770]  [<0000037985c437f6>] worker_thread+0x1f6/0x3d0
[   48.605772]  [<0000037985c4f7dc>] kthread+0x12c/0x150
[   48.605773]  [<0000037985bbd008>] __ret_from_fork+0x48/0x180
[   48.605775]  [<0000037986c247fa>] ret_from_fork+0xa/0x30
[   48.605777] Last Breaking-Event-Address:
[   48.605778]  [<0000037985c1afaa>] __warn_printk+0x10a/0x120
[   48.605780] ---[ end trace 0000000000000000 ]---

On my x86 laptop, offlining does not seem to be causing
anything, but hotplugging CPU0 again caused a hang. Couldn't capture a
dmesg output but journalctl shows;

kernel: CPU0 failed to report alive state

and

kernel: watchdog: BUG: soft lockup - CPU#12 stuck for 22s! [ServiceWorker t:563977]

Introduce a check for dev_offline_disabled() in target_store() and reject the
write if the CPU cannot be hotplugged, mirroring the behaviour of the
regular CPU online/offline interface.

Not sure if this is the best way to tackle this, another option would be
to fully remove the "target" from the attribute group for CPUs marked
non-hotpluggable. I just chose the least invasive way.

Thank you!
---
 kernel/cpu.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/kernel/cpu.c b/kernel/cpu.c
index 376d297a6292..09f0f8106a50 100644
--- a/kernel/cpu.c
+++ b/kernel/cpu.c
@@ -2754,6 +2754,10 @@ static ssize_t target_store(struct device *dev, struct device_attribute *attr,
 	ret = lock_device_hotplug_sysfs();
 	if (ret)
 		return ret;
+	if (dev_offline_disabled(dev)) {
+		unlock_device_hotplug();
+		return -EPERM;
+	}
 
 	mutex_lock(&cpuhp_state_mutex);
 	sp = cpuhp_get_step(target);



