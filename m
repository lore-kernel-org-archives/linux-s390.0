Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786952;
	b=X7/jH+ZG30DZbyTSvk0YIWeRGPc6UfELZLLGgs7eWju6/FqVGykTIy+0nfgfwNBFPX4l
	 duYfK3Ez02caEBuRTbzkPFiWP8g5B/hXEhk26TxdbjRMN8VuOkjjptazWNAovpOQyLmNl
	 38Flv+gZK6IRWSZbO/DTq8e/CNCtpZtU41yZO6bfXsGIR4tflfvXqofVZx0ykQJnbGV2q
	 TI9PDshHw/rNedrPerl6A6icq7ZUahRYbHdhYuFCX8X2OlXRYx3PeC4H02GrFCTefYulM
	 qw/3xg8wKweUJMNj+cr4G/pbFSnhKRtEbmAixv2lwIoQcz6BqAU7NA/mS7V5LeY7JDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786952;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=AIVsHINM2zYWVB7jexO9miY5GRXjKLSTg6hIGX/xOV4=;
	b=QYJqtnsIzHaWa6fEcwQLb87PRwpkUo4F7w1uRav6flGU/7zO6ef/AHGMUwiKSWQeaMx7
	 EG3p/VGv8vgehekPyJSiNA3TNVa3Vjtf+wFSezcy2GSxbPXjMUAIxnlFFCFvcqenRfNj/
	 8Vn1rTzJUWVDiOs5ZSv+1CvTikUuuuWsvy32gkKBrkiXhlDo0yMI+657inEz5QG2qrzHe
	 6WCAZ2zEJ6LHMq7BGe4sXAGwhoYef1Ifb935LQ2TNg8kTvksY92Vern2r0faj1X6DYLnD
	 aSjdCdji/BaqGAT4Y1tMItUxji9hAdBHQ5//yRf/krMYkQGw2bbb4nkVKIU9pTKmV8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ccqbz7V9;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B22F1606A330;
	Wed,  9 Dec 2026 03:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B22F1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ccqbz7V9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=AI
	VsHINM2zYWVB7jexO9miY5GRXjKLSTg6hIGX/xOV4=; b=Ccqbz7V9m1xTBUrUyU
	6Kt4a3li9UxUsm1kAPUa0MhzPWCiWNZQqtL51GWdcxjc/1u7zu+OWiYMSId+U2pf
	VqJbGF9FkwIZyrSuspU9k9bPHRxWhLuEaH9YXv7bOBl7WwZMrJhDpasYj4GLL1Cf
	5qeGjvT7yOG8s0sPZt77ZkA0A=
Received: from DESKTOP-8BCJEBG.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3vxz3yhhrXqCfNQ--.19296S2;
	Wed, 09 Dec 2026 11:28:56 +0800 (CST)
From: Yi Lu <cod2643377464@163.com>
To: Eric Farman <farman@linux.ibm.com>,
	Matthew Rosato <mjrosato@linux.ibm.com>
Cc: Yi Lu <amatri@whu.edu.cn>,
	Jing Chen <chenjing@whu.edu.cn>,
	Cong Wu <cnacwu@whu.edu.cn>,
	Ruichao Liang <ruichao.liang@ntu.edu.sg>,
	Halil Pasic <pasic@linux.ibm.com>,
	Vineeth Vijayan <vneethv@linux.ibm.com>,
	Peter Oberparleiter <oberpar@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	linux-s390@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] s390/vfio-ccw: Fix NULL workqueue destroy on init failure
Date: Wed,  9 Dec 2026 11:28:55 +0800
Message-ID: <20261209032855.395-1-cod2643377464@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wD3vxz3yhhrXqCfNQ--.19296S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tFy3tr1kWrWfZF13CF4Durg_yoW8WFyUpw
	s8Gr98t34xAr4j9ayDJrW8ZFZ5Ca1DtrWIkw1xZw1avr4rCr1kJ3yF9ayjyFy5ZrZ3tFy2
	yFW7GFZrZF18tw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jfGYLUUUUU=
X-CM-SenderInfo: hfrgjlyuttllquwuqiywtou0bp/xtbC0hjRv2sYyvhtkwAA3b

From: Yi Lu <amatri@whu.edu.cn>

In vfio_ccw_sch_init(), if create_singlethread_workqueue() fails,
execution jumps to out_regions where destroy_workqueue(vfio_ccw_work_q)
is called unconditionally while vfio_ccw_work_q is NULL. Unlike
kmem_cache_destroy() called in vfio_ccw_destroy_regions(),
destroy_workqueue() does not accept a NULL pointer and immediately
dereferences it in workqueue_sysfs_unregister(), causing a kernel oops.

Guard the destroy_workqueue() call in out_regions with a NULL check.

Found by static analysis on Linux 7.2.6. Cross-compiled for s390x and
runtime-tested in s390x QEMU with CONFIG_VFIO_CCW=m and failslab fault
injection to confirm the NULL pointer dereference and verify the fix.

Fixes: 60e05d1cf087 ("vfio-ccw: add some logging")
Cc: stable@vger.kernel.org
Reported-by: Jing Chen <chenjing@whu.edu.cn>
Reported-by: Cong Wu <cnacwu@whu.edu.cn>
Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>
Signed-off-by: Yi Lu <amatri@whu.edu.cn>
---
 drivers/s390/cio/vfio_ccw_drv.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/s390/cio/vfio_ccw_drv.c b/drivers/s390/cio/vfio_ccw_drv.c
index 7546bd1..06409ac 100644
--- a/drivers/s390/cio/vfio_ccw_drv.c
+++ b/drivers/s390/cio/vfio_ccw_drv.c
@@ -489,7 +489,8 @@ out_driver:
 	mdev_unregister_driver(&vfio_ccw_mdev_driver);
 out_regions:
 	vfio_ccw_destroy_regions();
-	destroy_workqueue(vfio_ccw_work_q);
+	if (vfio_ccw_work_q)
+		destroy_workqueue(vfio_ccw_work_q);
 	vfio_ccw_debug_exit();
 	return ret;
 }
-- 
2.43.0

