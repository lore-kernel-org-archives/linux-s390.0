Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409673;
	b=d4f0e9LURjHi6jih5adosFXpfwij4ypZ44C7L7hfBIwvjLKVvGvK/pKNTzGq4h2asoOU
	 hLuUXYttsvAWaD1Jy6CNbjm+sI0zohltUA6N1wZClsQ8WigJrWj+ipboGO/vu3g3o49Fa
	 WE830FZ/uF/12IAWkruMFa46gF9qVDoMBE6UgWUbY3ARHD2b6m1s8RiL90QfnRDr4FU5X
	 n7mlG5YqmTuUatYwTrv69A40FL7ILbd4Lz4Cv7Pivp2uMhyM3036Pu30tZ+B/LOLAQjga
	 H9g2k+X63eCheR0T8PNjyY1RMHZ4xv+sh9O7yyQQf3MYk9MYUjHECvupHN4rG5badDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409673;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HTMfeamvFOW4PFiDwJrRPml2jOTEOBFV7x9A4abdfZY=;
	b=WJ9zI/SXu74DAkppId3XqY6wfeLpOvGmsDofC1diDrp5oE4RGOZyRXWEOpQzkBIkLe/N
	 vuCPBOvA3b+FRIhgPLCXlXOBJZJXqUyDhlyOC1Ps5ZL01VlfWtbdDNKxnGzp3IuRkjs8s
	 xmM+StMz8Uds2iwWM3j7SSQPuERkFN9ljpCCNmvG1rUohNtGwWuVBDHcQA/89rqIYgoYI
	 5+ySwoyBforsOlqmXJN49wUINr5fIq2rCj0d/+VZL/Yk3UO5dXoiwIld76mnUA3KbZy0w
	 AQaO4EpmPuJ1Y6pQuohOPNCZVAyCg4mTP1CJ5HbdiwF2I43zw4wbn43OiIFCjKdewPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oxOzNgU7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 354D3606A321;
	Wed, 16 Dec 2026 08:27:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oxOzNgU7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA77E1F01566;
	Wed, 16 Dec 2026 08:27:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409672;
	bh=HTMfeamvFOW4PFiDwJrRPml2jOTEOBFV7x9A4abdfZY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oxOzNgU7Dk3vKMVEu3pL2gk/9o0x5EHa5qbM62I2Q+DB+9a8pNzIR5G/lXEvw4RF0
	 gaYwjfKPf91L3Zuup8acVrnMM78lCOfKqh10lB+Y79qCvBKwpwBBuIWwNNP669Ydtj
	 0FOZNjm+D0m7ElbVvt+FE3PGt/2y9n3D5Got2fdlFwUahpN69VIugDaAOKqdsZT6Zj
	 vsU1HDiCnuV3XtwS+Xvx+EnL6ASTkGpKVtS5wuP0GisfTnkr3YnLLzQOhE4QVUxXo9
	 Ul/thHWvp1cxCraXniYtU/l8ZjAVBLZ7w2T06GdFwra1BrWU/Gh0SH+jnlJRuQCF4k
	 DPjWXOhmTv9Mw==
From: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
To: gregkh@linuxfoundation.org
Cc: linux-serial@vger.kernel.org,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	linux-s390@vger.kernel.org
Subject: [PATCH 19/19] s390/fs3270: Use guard()s
Date: Wed, 16 Dec 2026 09:27:21 +0100
Message-ID: <63e44a948cf16cea092bd3046bfd94be825c56d5.1797409533.git.jirislaby@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797409533.git.jirislaby@kernel.org>
References: <cover.1797409533.git.jirislaby@kernel.org>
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

Use guard(mutex) for fs3270_mutex in fs3270_ioctl() and fs3270_open(),
and scoped_cond_guard(tty_current) for the controlling tty lookup in
fs3270_open(). This simplifies the code by dropping the explicit
unlocks, the out label with its gotos, the rc bookkeeping in
fs3270_ioctl() and the explicit tty_kref_put() calls.

The mutex was held until the end of both functions already, so the
locked region does not change. Neither do the return values.

Assisted-by: LLM
Signed-off-by: Jiri Slaby (SUSE) <jirislaby@kernel.org>
Cc: Heiko Carstens <hca@linux.ibm.com>
Cc: Vasily Gorbik <gor@linux.ibm.com>
Cc: Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: Sven Schnelle <svens@linux.ibm.com>
---
Cc: linux-s390@vger.kernel.org
---
 drivers/s390/char/fs3270.c | 60 +++++++++++++++++---------------------
 1 file changed, 27 insertions(+), 33 deletions(-)

diff --git a/drivers/s390/char/fs3270.c b/drivers/s390/char/fs3270.c
index 25f0a85d92fa..a173f825abd3 100644
--- a/drivers/s390/char/fs3270.c
+++ b/drivers/s390/char/fs3270.c
@@ -324,14 +324,14 @@ static long fs3270_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
 	char __user *argp;
 	struct fs3270 *fp;
 	struct raw3270_iocb iocb;
-	int rc;
 
 	fp = filp->private_data;
 	if (!fp)
 		return -ENODEV;
 	argp = (char __user *)arg;
-	rc = 0;
-	mutex_lock(&fs3270_mutex);
+
+	guard(mutex)(&fs3270_mutex);
+
 	switch (cmd) {
 	case TUBICMD:
 		fp->read_command = arg;
@@ -340,11 +340,9 @@ static long fs3270_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
 		fp->write_command = arg;
 		break;
 	case TUBGETI:
-		rc = put_user(fp->read_command, argp);
-		break;
+		return put_user(fp->read_command, argp);
 	case TUBGETO:
-		rc = put_user(fp->write_command, argp);
-		break;
+		return put_user(fp->write_command, argp);
 	case TUBGETMOD:
 		iocb.model = fp->view.model;
 		iocb.line_cnt = fp->view.rows;
@@ -353,14 +351,13 @@ static long fs3270_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
 		iocb.re_cnt = 20;
 		iocb.map = 0;
 		if (copy_to_user(argp, &iocb, sizeof(struct raw3270_iocb)))
-			rc = -EFAULT;
+			return -EFAULT;
 		break;
 	default:
-		rc = -ENOTTY;
-		break;
+		return -ENOTTY;
 	}
-	mutex_unlock(&fs3270_mutex);
-	return rc;
+
+	return 0;
 }
 
 /*
@@ -423,36 +420,35 @@ static int fs3270_open(struct inode *inode, struct file *filp)
 {
 	struct fs3270 *fp;
 	struct idal_buffer *ib;
-	int minor, rc = 0;
+	int minor, rc;
 
 	if (imajor(file_inode(filp)) != IBM_FS3270_MAJOR)
 		return -ENODEV;
 	minor = iminor(file_inode(filp));
 	/* Check for minor 0 multiplexer. */
 	if (minor == 0) {
-		struct tty_struct *tty = get_current_tty();
+		scoped_cond_guard(tty_current, return -ENODEV) {
+			struct tty_struct *tty = scoped_current_tty();
 
-		if (!tty || tty->driver->major != IBM_TTY3270_MAJOR) {
-			tty_kref_put(tty);
-			return -ENODEV;
+			if (tty->driver->major != IBM_TTY3270_MAJOR)
+				return -ENODEV;
+
+			minor = tty->index;
 		}
-		minor = tty->index;
-		tty_kref_put(tty);
 	}
-	mutex_lock(&fs3270_mutex);
+
+	guard(mutex)(&fs3270_mutex);
+
 	/* Check if some other program is already using fullscreen mode. */
 	fp = (struct fs3270 *)raw3270_find_view(&fs3270_fn, minor);
 	if (!IS_ERR(fp)) {
 		raw3270_put_view(&fp->view);
-		rc = -EBUSY;
-		goto out;
+		return -EBUSY;
 	}
 	/* Allocate fullscreen view structure. */
 	fp = fs3270_alloc_view();
-	if (IS_ERR(fp)) {
-		rc = PTR_ERR(fp);
-		goto out;
-	}
+	if (IS_ERR(fp))
+		return PTR_ERR(fp);
 
 	init_waitqueue_head(&fp->wait);
 	fp->fs_pid = get_pid(task_pid(current));
@@ -460,7 +456,7 @@ static int fs3270_open(struct inode *inode, struct file *filp)
 			      RAW3270_VIEW_LOCK_BH);
 	if (rc) {
 		fs3270_free_view(&fp->view);
-		goto out;
+		return rc;
 	}
 
 	/* Allocate idal-buffer. */
@@ -468,8 +464,7 @@ static int fs3270_open(struct inode *inode, struct file *filp)
 	if (IS_ERR(ib)) {
 		raw3270_put_view(&fp->view);
 		raw3270_del_view(&fp->view);
-		rc = PTR_ERR(ib);
-		goto out;
+		return PTR_ERR(ib);
 	}
 	fp->rdbuf = ib;
 
@@ -477,13 +472,12 @@ static int fs3270_open(struct inode *inode, struct file *filp)
 	if (rc) {
 		raw3270_put_view(&fp->view);
 		raw3270_del_view(&fp->view);
-		goto out;
+		return rc;
 	}
 	stream_open(inode, filp);
 	filp->private_data = fp;
-out:
-	mutex_unlock(&fs3270_mutex);
-	return rc;
+
+	return 0;
 }
 
 /*
-- 
2.56.1

