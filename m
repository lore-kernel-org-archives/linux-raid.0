Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796877211;
	b=JGFm//KpZyPqtKEZKLSk7ofaLmc1uGZWF+wIgzCer6QfcQ5cmbjMpT7GELTU6yURP5c2
	 aH0zM+LODPwUTaiG9owluJQA1gnWQJRj3XU2kU7NjRLac3taFEQZyQ84R2PbuPbnl8G7I
	 4smrGfEOawc2XFc8gSGlnghEoLeHqU1DkV+cvv+Jwoh1JYzodGrA13/fc/dEIv7wUQR52
	 qmO5zuR6Uy3JdYYhafpFttfZBwRZ9ygAPkFJ3AP1RRiZMQWlAptfnGCWyL89afH6F6gly
	 mDjmt1gptv5kLyVtA8R9WC/h9BneO4SSY5oM9xQcsjLDV93gu6d7t/ORQJd9gUzvISw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796877211;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=meFn+rWoJIcPvtfhbISHMsXg4VFmPy0tq1WsrQ3UqtE=;
	b=wPU0bvOGt7NKIclPlyVngf8ywA5zvJssQMnHz9mOyXsan+jv5KcPcGqBvp3NQmXnz1Sw
	 Nsvjsfs9Bw/Zo3amds54rDuqPwYhV7hSL6cfstWqOdEbTTSuBxGRYIPiQEcurMLGzDg4O
	 /RHjGIbT76cS3dGWlOOHZexzOXnagDHgzL8iCJmp5RvsONSYKcZLZdDu2/oeMm9wqBskh
	 fWLXF/nrPzjudyrgSnQU2x7Q7xVhN+mtfRPCvTjheMEYJbnteFEROS8o5fHvxoTSa66NX
	 XXQs3LFXy4VQ8q9y7GdKhmI/3hcA9Cr3paIsIHrtvIxvA2SOu0v7x70lTJa9uH3BkKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FED0606A31A
	for <linux-raid@vger.kernel.org>; Thu, 10 Dec 2026 04:33:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FED0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-5384e381fbbso1611476b6e.2
        for <linux-raid@vger.kernel.org>; Wed, 09 Dec 2026 20:33:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796877210; x=1797482010;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=meFn+rWoJIcPvtfhbISHMsXg4VFmPy0tq1WsrQ3UqtE=;
        b=aQsYtva2ii+nKGQ2L/SA4voyHlMPttHjWTuCFU5Pk6U6xkFCEg5f+eVD/ZKUv7Z86B
         CuKXD70Bidoj7Lvanbc7IQEeSe26ctIKb525pt3wspzbAB44pp2cNh10mkVzLR1hOzQT
         wT3xzOMpK5jAPMwmmD/dKyuToMqQ5HLPIvtQoKAc+jFWUfcBlvsZByL4k5U+R6Z7ApVo
         xQSHzab9CxOq5zn4rUix2739EfY8SaQKK5nU3hqxjdI6Y7kUmsPXw4dVjEgt4z/WcXLz
         3zp6+o5SIHg8TMV8ZMDvfjyHepe3zxhyoiydIxhRAR2xkvSsn/0NR1dG6f1OtdIsnQ0v
         RDyA==
X-Forwarded-Encrypted: i=1; AL+hErEa6JfGIZleWfEf1R4RBgOGVEAAgnQj22Ljq9bZbk0RAvJ4pqTMP3V4BWbbWw+/ENTkgCOLtd1u8YeV@vger.kernel.org
X-Gm-Message-State: AB4q+uGq5xnBCpMHM+nzzwFBfJiZdw0u2FtIlyjtR8QEADsl8T5NMPlp
	+eW17dvpZdce9sxR0aYCN65mEBYdyIh05r5Pp9ibgd7yMpNO/AlTgVE/OSRBOF2Qs2DEllUBk7V
	9t9rx/otgV3RsbFbbHQTy081yR7MGOsAG9BAUTeC5bGYgyNO7gs88fLMs9zI=
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:10d3:b0:573:6ee8:23b0 with SMTP id
 5614622812f47-57f93d9dcf2mr4845982b6e.34.1796877210367; Wed, 09 Dec 2026
 20:33:30 -0800 (PST)
Date: Wed, 09 Dec 2026 20:33:30 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b1a2b9a.632e6a64.1258a2.0007.GAE@google.com>
Subject: [syzbot] Monthly raid report (Dec 2026)
From: syzbot <syzbot+list1121660ed79c774ad294@syzkaller.appspotmail.com>
To: linux-kernel@vger.kernel.org, linux-raid@vger.kernel.org, song@kernel.org, 
	syzkaller-bugs@googlegroups.com, yukuai@fygo.io
Content-Type: text/plain; charset="UTF-8"

Hello raid maintainers/developers,

This is a 31-day syzbot report for the raid subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/raid

During the period, 2 new issues were detected and 0 were fixed.
In total, 6 issues are still open and 11 have already been fixed.
There are also 8 low-priority issues.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 515     Yes   possible deadlock in __kernfs_remove (3)
                  https://syzkaller.appspot.com/bug?extid=1075f6dc93f398c1857e
<2> 49      Yes   BUG: unable to handle kernel paging request in free_conf
                  https://syzkaller.appspot.com/bug?extid=270624bb31d478afe62e
<3> 63      Yes   UBSAN: array-index-out-of-bounds in super_90_sync
                  https://syzkaller.appspot.com/bug?extid=9e3014263a35700ab49b

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
